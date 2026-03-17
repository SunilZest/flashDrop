import 'dart:convert';
import 'dart:isolate';

Future<List<double>> parseLargeJson(String jsonStr) async {
  return await Isolate.run(() {
    final data = json.decode(jsonStr) as List;
    return data.map((e) => (e as num).toDouble()).toList();
  });
}

String generateDummyJson() {
  final list = List.generate(50000, (i) => i + (i % 100));
  return list.toString();
}
