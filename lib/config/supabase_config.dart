class SupabaseConfig {
  static const String baseUrl = 'https://rpblbedyqmnzpowbumzd.supabase.co';
  static const String anonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJwYmxiZWR5cW1uenBvd2J1bXpkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzYwNjE0NDgsImV4cCI6MjA1MTYzNzQ0OH0.QaMJlyqhZcPorbFUpImZAynz3o2l0xDfq_exf2wUrTs';

  static String get recipesEndpoint => '$baseUrl/rest/v1/recipes';
}
