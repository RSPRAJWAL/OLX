package mvc_olx.service;

import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;
import java.time.Period;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.CacheControl;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.ModelAndView;

import mvc_olx.dao.CustomerDao;
import mvc_olx.dto.Customer;
import mvc_olx.dto.Product;

@Component
public class CustomerService {

	@Autowired
	CustomerDao dao;

	public ModelAndView load() {
		ModelAndView andView = new ModelAndView("Signup.jsp");
		andView.addObject("customer", new Customer());

		return andView;
	}

	public ModelAndView signup(Customer customer, String date) {
		ModelAndView andView = new ModelAndView();

		Date dob = Date.valueOf(date);
		int age = Period.between(dob.toLocalDate(), LocalDate.now()).getYears();
		if (age < 18) {
			andView.setViewName("Signup.jsp");
			andView.addObject("customer", customer);
			andView.addObject("msg", "You have to be 18+ to create Account");
		} else {
			if (dao.find(customer.getMobile()).isEmpty()) {
				customer.setAge(age);
				customer.setDob(dob);
				dao.save(customer);
				andView.setViewName("Home.jsp");
				andView.addObject("msg", "Account Created Successfully Your Customer Id is : " + customer.getId());

			} else {
				andView.setViewName("Signup.jsp");
				andView.addObject("customer", customer);
				andView.addObject("msg", "Mobile Number already Exists");
			}
		}

		return andView;
	}

	public ModelAndView login(int cid, String password, HttpSession session) {
		ModelAndView andView = new ModelAndView();
		Customer customer = dao.find(cid);
		if (customer == null) {
			andView.setViewName("Login.jsp");
			andView.addObject("msg", "Incorrect Customer Id");
		} else {
			if (customer.getPassword().equals(password)) {
				session.setAttribute("customer", customer);
				andView.setViewName("Home.jsp");
				andView.addObject("msg", "Login Success");
			} else {
				andView.setViewName("Login.jsp");
				andView.addObject("msg", "Incorrect Password");
			}
		}
		return andView;
	}

	public ModelAndView logout(HttpSession session) {
		ModelAndView andView = new ModelAndView("Home.jsp");
		if (session.getAttribute("customer") == null) {
			andView.addObject("msg", "Session Expired");
		} else {
			session.invalidate();
			andView.addObject("msg", "Logout Success");
		}
		return andView;
	}

	public ModelAndView addProduct(String pname, double pprice, MultipartFile pimage, String category, String age, HttpSession session)
			throws IOException {
		Customer customer = (Customer) session.getAttribute("customer");
		ModelAndView andView = new ModelAndView();
		if (customer == null) {
			andView.setViewName("Login.jsp");
			andView.addObject("msg", "First Login Then only You can Sell");
			return andView;
		}

		Product product = new Product();

		product.setName(pname);
		product.setPrice(pprice);
		product.setCategory(category);
		product.setAge(age);
		product.setSold(customer.getId());

		byte[] pic = null;
		if (pimage != null && !pimage.isEmpty()) {
			pic = pimage.getBytes();
		}

		product.setImage(pic);
		if (pimage != null) {
			product.setImageType(pimage.getContentType());
		}

		List<Product> list = customer.getProducts();
		if (list == null) {
			list = new ArrayList<Product>();
		}
		list.add(product);

		customer.setProducts(list);

		dao.update(customer);

		andView.setViewName("Home.jsp");
		andView.addObject("msg", "Added Product for Sale");

		return andView;
	}

	public ModelAndView addMoney(double money, String password, HttpSession session) {
		ModelAndView andView = new ModelAndView();
		Customer customer = (Customer) session.getAttribute("customer");
		if (customer == null) {
			andView.setViewName("Login.jsp");
			andView.addObject("msg", "First Login Then only You can Add Money");
			return andView;
		}
		if (!customer.getPassword().equals(password)) {
			andView.setViewName("AddMoney.jsp");
			andView.addObject("msg", "Incorrect Password! Could not add money.");
			return andView;
		}
		customer.setWallet(customer.getWallet() + money);
		dao.update(customer);

		andView.setViewName("Home.jsp");
		andView.addObject("msg", "Added Money in wallet");

		return andView;
	}

	public ModelAndView wallet(HttpSession session) {
		ModelAndView andView = new ModelAndView();
		Customer customer = (Customer) session.getAttribute("customer");
		if (customer == null) {
			andView.setViewName("Login.jsp");
			andView.addObject("msg", "First Login Then only You can view Wallet");
			return andView;
		}

		Customer fresh = dao.find(customer.getId());
		if (fresh != null) {
			session.setAttribute("customer", fresh);
		}

		andView.setViewName("Wallet.jsp");
		return andView;
	}

	public ModelAndView displayProducts(HttpSession session) {

		ModelAndView andView = new ModelAndView();

		Customer customer = (Customer) session.getAttribute("customer");

		List<Product> products = dao.fetchProduct();
		List<Product> products1 = new ArrayList<>();
		for (Product product : products) {
			if (product.getBought() == 0) {
				products1.add(product);
			}
		}

		if (products1.isEmpty()) {
			andView.addObject("msg", "No Products You can Purchase");
			andView.setViewName("Home.jsp");
		} else {
			andView.addObject("list", products1);
			andView.setViewName("Buy.jsp");
		}

		return andView;
	}

	public ModelAndView buyProduct(HttpSession session, int id, String password) {
		ModelAndView andView = new ModelAndView();
		Customer customer = (Customer) session.getAttribute("customer");
		if (customer == null) {
			andView.setViewName("Login.jsp");
			andView.addObject("msg", "First Login Then only You can Buy");
		} else {
			if (!customer.getPassword().equals(password)) {
				andView.setViewName("Home.jsp");
				andView.addObject("msg", "Incorrect Password! Purchase Failed.");
				return andView;
			}
			Product product = dao.findProduct(id);
			if (product == null || product.getBought() != 0) {
				andView.setViewName("Home.jsp");
				andView.addObject("msg", "Product is not available for purchase");
				return andView;
			}
			if (product.getSold() == customer.getId()) {
				andView.setViewName("Home.jsp");
				andView.addObject("msg", "You cannot buy your own product");
				return andView;
			}

			if (customer.getWallet() < product.getPrice()) {
				andView.addObject("msg", "Insufficient Balance");
				andView.setViewName("Home.jsp");
			} else {
				customer.setWallet(customer.getWallet() - product.getPrice());
				Customer customer2 = dao.find(product.getSold());
				if (customer2 == null) {
					andView.setViewName("Home.jsp");
					andView.addObject("msg", "Seller account not found for this product");
					return andView;
				}
				customer2.setWallet(customer2.getWallet() + product.getPrice());

				product.setBought(customer.getId());
				List<Product> products = customer.getProducts();
				products.add(product);

				dao.update(customer);
				dao.update(customer2);
				andView.setViewName("Home.jsp");
				andView.addObject("msg", "Purchased Successfully and will be delivered to " + customer.getAddress());

			}
		}

		return andView;
	}

	public ResponseEntity<byte[]> productImage(int id) {
		Product product = dao.findProduct(id);
		if (product == null || product.getImage() == null || product.getImage().length == 0) {
			return ResponseEntity.status(HttpStatus.NOT_FOUND).build();
		}

		String type = product.getImageType();
		if (type == null || type.trim().isEmpty()) {
			byte[] img = product.getImage();
			if (img.length >= 12
					&& (img[0] & 0xFF) == 0x52 && (img[1] & 0xFF) == 0x49 && (img[2] & 0xFF) == 0x46
					&& (img[3] & 0xFF) == 0x46
					&& (img[8] & 0xFF) == 0x57 && (img[9] & 0xFF) == 0x45 && (img[10] & 0xFF) == 0x42
					&& (img[11] & 0xFF) == 0x50) {
				type = "image/webp";
			} else if (img.length >= 8
					&& (img[0] & 0xFF) == 0x89 && (img[1] & 0xFF) == 0x50 && (img[2] & 0xFF) == 0x4E
					&& (img[3] & 0xFF) == 0x47) {
				type = "image/png";
			} else if (img.length >= 3
					&& (img[0] & 0xFF) == 0xFF && (img[1] & 0xFF) == 0xD8 && (img[2] & 0xFF) == 0xFF) {
				type = "image/jpeg";
			} else if (img.length >= 6) {
				String header = new String(img, 0, 6);
				if (header.startsWith("GIF87a") || header.startsWith("GIF89a")) {
					type = "image/gif";
				}
			}
		}
		MediaType mediaType = MediaType.APPLICATION_OCTET_STREAM;
		if (type != null && !type.trim().isEmpty()) {
			try {
				mediaType = MediaType.parseMediaType(type);
			} catch (Exception ignored) {
				mediaType = MediaType.APPLICATION_OCTET_STREAM;
			}
		}

		HttpHeaders headers = new HttpHeaders();
		headers.setContentType(mediaType);
		headers.setCacheControl(CacheControl.noStore());

		return new ResponseEntity<>(product.getImage(), headers, HttpStatus.OK);
	}

}
