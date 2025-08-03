import 'dart:js' as js;

class Env {
  static String get apiUrl {
    final api = js.context['env']?['API_URL'];
    return api ?? 'http://localhost:5000'; // fallback
  }
}
