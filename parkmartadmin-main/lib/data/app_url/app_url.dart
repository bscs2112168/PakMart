class AppUrl {
  static const String baseApi = "http://$ANDROID_EMULATOR_IP:$PORT";
  static const PORT = "2000";
  static const String NGROK =
      "https://8707-2400-adc1-136-6300-4ce4-acd0-d726-8939.ngrok-free.app";
  static const String LOCAL_HOST = "localhost";
  static const String MAC_IP = "192.168.18.91";
  static const String ANDROID_EMULATOR_IP = "10.0.2.2";
  static const String TEMP_IP = "172.16.182.32";

  // seller

  static const GET_ALL_USERS = "$baseApi/users";

  static const GET_ALL_SELLERS = "$baseApi/api/get-seller";
  static String getSellerProductsUrl(String sellerId) {
    return "$baseApi/get-products-by-sellerId/$sellerId";
  }

  static String getTotalReceivedLeadsURL(String sellerId) {
    return "$baseApi/get-total-rfqs/$sellerId";
  }

  static String fetchUserAnalyticsUrl(String sellerId) {
    return "$baseApi/rfq/status-counts/seller/$sellerId";
  }
}
