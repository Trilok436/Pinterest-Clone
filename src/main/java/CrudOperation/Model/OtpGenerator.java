package CrudOperation.Model;

import java.util.Random;

public class OtpGenerator {
	public String Otp() {
		Random r = new Random();
		String str = "1234567890";
		StringBuilder otp = new StringBuilder();
		for(int i = 0; i<6; i++) {
			int index = r.nextInt(str.length());
			otp.append(str.charAt(index));
		}
		return otp.toString();
	}
}
