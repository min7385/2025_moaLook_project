package com.future.my.member;

import java.security.MessageDigest;
import java.security.SecureRandom;

public class PasswordUtil {

	public static String hash(String raw) {
		try {
			byte[] salt = new byte[16];
			new SecureRandom().nextBytes(salt);
			return toHex(salt) + ":" + sha256(salt, raw);
		} catch (Exception e) {
			throw new IllegalStateException(e);
		}
	}

	public static boolean matches(String raw, String stored) {
		if (raw == null || stored == null) {
			return false;
		}
		int idx = stored.indexOf(':');
		if (idx < 0) {
			return false;
		}
		try {
			byte[] salt = fromHex(stored.substring(0, idx));
			String expect = stored.substring(idx + 1);
			return sha256(salt, raw).equals(expect);
		} catch (Exception e) {
			return false;
		}
	}

	private static String sha256(byte[] salt, String raw) throws Exception {
		MessageDigest md = MessageDigest.getInstance("SHA-256");
		md.update(salt);
		byte[] digest = md.digest(raw.getBytes("UTF-8"));
		return toHex(digest);
	}

	private static String toHex(byte[] bytes) {
		StringBuilder sb = new StringBuilder();
		for (int i = 0; i < bytes.length; i++) {
			sb.append(String.format("%02x", bytes[i] & 0xff));
		}
		return sb.toString();
	}

	private static byte[] fromHex(String hex) {
		byte[] bytes = new byte[hex.length() / 2];
		for (int i = 0; i < bytes.length; i++) {
			bytes[i] = (byte) Integer.parseInt(hex.substring(i * 2, i * 2 + 2), 16);
		}
		return bytes;
	}
}