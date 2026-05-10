package mvc_olx.controller;

import java.io.IOException;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.ModelAndView;

import mvc_olx.dto.Customer;
import mvc_olx.service.CustomerService;

@Controller
public class CustomerController {

	@Autowired
	CustomerService service;

	@RequestMapping("load")
	public ModelAndView load() {
		return service.load();
	}

	@PostMapping("signup")
	public ModelAndView signup(@ModelAttribute Customer customer, @RequestParam("bdate") String bdate) {
		return service.signup(customer, bdate);
	}

	@PostMapping("login")
	public ModelAndView login(@RequestParam("cid") int cid, @RequestParam("password") String password, HttpSession session) {
		return service.login(cid, password, session);
	}

	@RequestMapping("logout")
	public ModelAndView logout(HttpSession session) {
		return service.logout(session);
	}

	@PostMapping("addproduct")
	public ModelAndView addProduct(@RequestParam("pname") String pname, @RequestParam("pprice") double pprice,
			@RequestParam("pimage") MultipartFile pimage, @RequestParam("category") String category, @RequestParam("page") String age, HttpSession session) throws IOException {
		return service.addProduct(pname, pprice, pimage, category, age, session);
	}

	@PostMapping("addmoney")
	public ModelAndView addMoney(@RequestParam("money") double money, @RequestParam("password") String password, HttpSession session) {
		return service.addMoney(money, password, session);
	}

	@RequestMapping("displayproducts")
	public ModelAndView displayProducts(HttpSession session) {
		return service.displayProducts(session);
	}

	@RequestMapping("wallet")
	public ModelAndView wallet(HttpSession session) {
		return service.wallet(session);
	}

	@PostMapping("buy")
	public ModelAndView buyProducts(@RequestParam("id") int id, @RequestParam("password") String password, HttpSession session) {
		return service.buyProduct(session, id, password);
	}

	@RequestMapping("product-image")
	@ResponseBody
	public ResponseEntity<byte[]> productImage(@RequestParam("id") int id) {
		return service.productImage(id);
	}

}
