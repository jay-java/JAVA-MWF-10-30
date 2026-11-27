<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="seller-header.jsp"%>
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
						<form action="Product" method="post" enctype="multipart/form-data">
							<div class="row g-4 wow fadeInUp" data-wow-delay="0.1s">
								<input type="hidden" name="sid" value="<%=s.getId()%>">
								<div class="col-lg-12 col-xl-12">
									<div class="form-floating">
										<input type="file" name="image" class="form-control" id="name"
											placeholder="Your Name"> <label for="name">Product
											Image</label>
									</div>
								</div>
								<div class="col-lg-12 col-xl-12">
									<div class="form-floating">
										<input type="text" name="pname" class="form-control" id="name"
											placeholder="Your Name"> <label for="name">Product
											Name</label>
									</div>
								</div>
								<div class="col-lg-12 col-xl-12">
									<div class="form-floating">
										<input type="text" name="pcategory" class="form-control"
											id="name" placeholder="Your Name"> <label for="name">Product
											Category</label>
									</div>
								</div>

								<div class="col-lg-12 col-xl-12">
									<div class="form-floating">
										<input type="text" name="pprice" class="form-control"
											id="name" placeholder="Your Name"> <label for="name">Product
											Price</label>
									</div>
								</div>
								<div class="col-lg-12 col-xl-12">
									<div class="form-floating">
										<input type="text" name="pdesc" class="form-control" id="name"
											placeholder="Your Name"> <label for="name">Product
											Description</label>
									</div>
								</div>

								<div class="col-12">
									<button name="action" value="uploadproduct"
										class="btn btn-primary w-100 py-3">Upload</button>
								</div>
							</div>
						</form>
					</div>

				</div>
			</div>
		</div>
	</div>
</body>
</html>