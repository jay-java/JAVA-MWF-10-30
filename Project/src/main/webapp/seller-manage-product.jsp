<%@page import="dao.ProductDao"%>
<%@page import="model.Product"%>
<%@page import="java.util.List"%>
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
	<div class="container-fluid py-5">
		<div class="container py-5">
			<div class="table-responsive">
				<table class="table">
					<thead>
						<tr>
							<th scope="col">Image</th>
							<th scope="col">Product Name</th>
							<th scope="col">Product Price</th>
							<th scope="col">Product Category</th>
							<th scope="col">Product Description</th>
							<th scope="col">Edit</th>
							<th scope="col">Remove</th>
						</tr>
					</thead>
					<tbody>
						<%
						List<Product> list = ProductDao.getProductsBySid(s.getId());
						%>
						<%
						for (Product p : list) {
						%>
						<tr>
							<th scope="row"><img alt="" src="images/<%=p.getPimage()%>"
								width="100px"></th>
							<td>
								<p class="mb-0 py-4"><%=p.getPname()%></p>
							</td>
							<td>
								<p class="mb-0 py-4"><%=p.getPprice()%></p>
							</td>
							<td>
								<p class="mb-0 py-4"><%=p.getPcategory()%></p>
							</td>
							<td>
								<p class="mb-0 py-4"><%=p.getPdesc()%></p>
							</td>
							<td><a href="">Edit</a></td>

							<td><a href="">Remove</a></td>



						</tr>
						<%
						}
						%>
					</tbody>
				</table>
			</div>

		</div>
	</div>

</body>
</html>