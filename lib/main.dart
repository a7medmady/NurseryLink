import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/cachehelper.dart';
import 'package:nurserylink/core/features/admin/presentation/cubit/cubit.dart';
import 'package:nurserylink/core/features/admin/presentation/screens/admin_display.dart';
import 'package:nurserylink/core/features/auth/presentation/cubit/cubit.dart';
import 'package:nurserylink/core/features/auth/presentation/screens/login.dart';
import 'package:nurserylink/core/features/parent/presentation/screens/parent_display.dart';
import 'package:nurserylink/core/features/teacher/presentation/screens/teacher_display.dart';
import 'package:nurserylink/core/splash/screens/page_view.dart';
import 'package:nurserylink/core/splash/screens/splash.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Cachehelper.initial();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit()),
        BlocProvider(create: (context) => AdminCubit(),)
      ],
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        minTextAdapt: true,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          routes: {
            'splash': (context) => const Splash(),
            'page': (context) => const Boarding(),
            'login': (context) => const Login(),
            'teacher display': (context) => const TeacherDisplay(),
            'parent display': (context) => const ParentDisplay(),
            'admin display': (context) => const AdminDisplay(),
          },
          initialRoute: 'admin display',
        ),
      ),
    );
  }
}
