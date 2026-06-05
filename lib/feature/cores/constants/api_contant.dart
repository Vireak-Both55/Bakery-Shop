import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiContant {
  static final String projectId = dotenv.env['PROJECT_ID'] ?? '';
  static final String anonKey = dotenv.env['ANON_KEY'] ?? '';
  static final String supabaseUrl = dotenv.env['SUPABASE_URL'] ?? '';
  // ============================================== Bakong KHQR =============================
  static final String khqrToken = dotenv.env["BAKONG_KHQR"] ?? "";
  static final String bakongAccId = dotenv.env["BAKONG_ACC_ID"] ?? "";
  // ============================================== Dio Api ==============================
  static final String supabaseFunCheckBakongUrl = dotenv.env["SUPABASE_FUN_CHECK_BAKONG_URL"] ?? "";
  static final String bakongUrl = dotenv.env["BAKONG_URL"] ?? "";
}
