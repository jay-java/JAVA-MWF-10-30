package controller;

import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import dao.ProductDao;
import model.Product;

@WebServlet("/Product")
public class ProductController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public ProductController() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	private String extractfilename(Part file) {
		String cd = file.getHeader("content-disposition");
		System.out.println(cd);
		String[] items = cd.split(";");
		for (String string : items) {
			if (string.trim().startsWith("filename")) {
				return string.substring(string.indexOf("=") + 2, string.length() - 1);
			}
		}
		return "";
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = request.getParameter("action");
		if (action.equalsIgnoreCase("upload")) {
			System.out.println(action);
			Product p = new Product();
			String savePath = "C:\\Users\\topst\\JAVA MWF 10-30\\Project\\src\\main\\webapp\\images";
			File fileSaveDir = new File(savePath);
			if (!fileSaveDir.exists()) {
				fileSaveDir.mkdir();
			}
			Part file1 = request.getPart("image");
			String fileName = extractfilename(file1);
			file1.write(savePath + File.separator + fileName);
			String filePath = savePath + File.separator + fileName;

			String savePath2 = "C:\\Users\\topst\\JAVA MWF 10-30\\Project\\src\\main\\webapp\\images";
			File imgSaveDir = new File(savePath2);
			if (!imgSaveDir.exists()) {
				imgSaveDir.mkdir();
			}
			p.setSid(Integer.parseInt(request.getParameter("sid")));
			p.setPimage(fileName);
			p.setPname(request.getParameter("pname"));
			p.setPcategory(request.getParameter("pcategory"));
			p.setPprice(Integer.parseInt(request.getParameter("pprice")));
			p.setPdesc(request.getParameter("pdesc"));
			ProductDao.uploadProduct(p);
			response.sendRedirect("seller-home.jsp");
		}
		if (action.equalsIgnoreCase("uploadproduct")) {
			System.out.println(action);
			Product p = new Product();
			String savePath = "C:\\Users\\topst\\JAVA MWF 10-30\\Project\\src\\main\\webapp\\images";
			File fileSaveDir = new File(savePath);
			if (!fileSaveDir.exists()) {
				fileSaveDir.mkdir();
			}
			Part file1 = request.getPart("image");
			String fileName = extractfilename(file1);
			file1.write(savePath + File.separator + fileName);
			String filePath = savePath + File.separator + fileName;

			String savePath2 = "C:\\Users\\topst\\JAVA MWF 10-30\\Project\\src\\main\\webapp\\images";
			File imgSaveDir = new File(savePath2);
			if (!imgSaveDir.exists()) {
				imgSaveDir.mkdir();
			}
			p.setSid(Integer.parseInt(request.getParameter("sid")));
			p.setPimage(fileName);
			p.setPname(request.getParameter("pname"));
			p.setPcategory(request.getParameter("pcategory"));
			p.setPprice(Integer.parseInt(request.getParameter("pprice")));
			p.setPdesc(request.getParameter("pdesc"));
			ProductDao.uploadProduct(p);
			response.sendRedirect("seller-home.jsp");
		}
	}

}
