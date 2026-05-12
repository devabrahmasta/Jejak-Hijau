



class ApiConstants {
  ApiConstants._();


  // TODO: Ganti dengan nilai dari .env / flutter_dotenv
  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://your-project-id.supabase.co',
  );

  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: 'your-supabase-anon-key-here',
  );


  static const String fastApiBaseUrl = String.fromEnvironment(
    'FASTAPI_BASE_URL',
    defaultValue: 'http://10.0.2.2:8000/api/v1', // localhost untuk emulator Android
  );


  static const String sentinelHubClientId = String.fromEnvironment(
    'SENTINEL_HUB_CLIENT_ID',
    defaultValue: '',
  );

  static const String sentinelHubClientSecret = String.fromEnvironment(
    'SENTINEL_HUB_CLIENT_SECRET',
    defaultValue: '',
  );


  static const String watchpointsPath = '/watchpoints';
  static const String ndviPath = '/ndvi';
  static const String feedPath = '/feed';
  static const String konsesiPath = '/konsesi';
}
