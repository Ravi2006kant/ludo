import 'package:flutter/material.dart';
import 'import.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: "https://vyaqjiqpraayhgrliiua.supabase.co",
    publishableKey: "sb_publishable_hdjY0p_l81keBBy1wAyKUQ_8elaVT7h",
  );
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => DiceController())],
      child: const App(),
    ),
  );
}
