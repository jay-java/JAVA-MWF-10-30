<%@ include file="header.jsp"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<!-- Contucts Start -->
	<div class="container-fluid contact py-5">
		<div class="container py-5">
			<div class="p-5 bg-light rounded">
				<div class="row g-4">

					<div class="col-lg-12">
						<%
						String email = (String) request.getAttribute("email");
						%>
						<%
						String msg = (String) request.getAttribute("msg");
						if (msg != null) {
						%>

						<h4
							class="text-primary border-primary border-2 d-inline-block pb-2">
							<%
							out.print(msg);
							%>
						</h4>
						<%
						}
						%>
						<form action="SellerController" method="post">
							<div class="row g-4 wow fadeInUp" data-wow-delay="0.1s">
								<div class="col-lg-12 col-xl-12">
									<div class="form-floating">
										<input type="hidden" name="email" value="<%=email%>">
										<input type="password" name="np" class="form-control"
											id="name" placeholder="Your OTP"> <label for="name">New
											Password</label> 
										<input type="password" name="cnp"
											class="form-control" id="name" placeholder="Your OTP">
										<label for="name">Confirm New Password</label>

									</div>
								</div>

								<div class="col-12">
									<button name="action" value="np"
										class="btn btn-primary w-100 py-3">New Password</button>
								</div>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- Contuct End -->
</body>
</html>