import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nurserylink/core/features/admin/data/models/admin_model.dart';
import 'package:nurserylink/core/features/admin/data/models/parent_model.dart';
import 'package:nurserylink/core/features/admin/data/models/teacher_model.dart';
import 'package:nurserylink/core/features/admin/presentation/cubit/state.dart';
import 'package:nurserylink/core/features/admin/presentation/screens/admin_admin.dart';
import 'package:nurserylink/core/features/admin/presentation/screens/admin_home.dart';
import 'package:nurserylink/core/features/admin/presentation/screens/admin_parent.dart';
import 'package:nurserylink/core/features/admin/presentation/screens/admin_teacher.dart';
import 'package:nurserylink/core/network/api.dart';
import 'package:nurserylink/core/network/requestApi.dart';

class AdminCubit extends Cubit<AdminState> {
  AdminCubit() : super(AdminInitial());

  // define cubit for project
  static AdminCubit get(context) => BlocProvider.of(context);

  // define screens and bottom navigation
  int currentIndex = 0;
  final List<Widget> screens = [
    AdminHome(),
    Admin(),
    AdminTeacher(),
    AdminParent(),
    AdminHome(),
  ];

  // change screens
  void changeScreen(int index) {
    currentIndex = index;
    emit(ChangeScreen());
  }
  // final List<String> title = ['NurseryLink', 'Teachers', 'Parents', 'Students'];

  // bottom navigation
  final List<Map<String, dynamic>> items = const [
    {'icon': Icons.dashboard_rounded, 'label': 'Home'},
    {'icon': Icons.admin_panel_settings_rounded, 'label': 'Admin'},
    {'icon': Icons.group, 'label': 'Teachers'},
    {'icon': Icons.family_restroom_rounded, 'label': 'Parents'},
    {'icon': Icons.child_friendly_rounded, 'label': 'Students'},
  ];

  // define dio
  final dio = Dio();

  // define api url and request api
  final ApiRequest apiRequest = ApiRequest();
  final Api api = Api();



// -------------------------------------------------------------------------------
// admin

  // get admins
  List<AdminModel> admins = [];
  void getAdmins() async {
    try {
      emit(GetAdminLoading());
      admins.clear();
      final response = await apiRequest.get(url: api.admin);
      for (var admin in response.data) {
        admins.add(AdminModel.fromJson(admin));
      }
      emit(GetAdminSuccess());
    } on DioException catch (e) {
      emit(GetAdminError(e.response!.data['message']));
    } catch (e) {
      emit(GetAdminError(e.toString()));
    }
  }

  // add admin
  void addAdmin({required String name, required String email, required String password}) async {
    try {
      emit(AddAdminLoading());
      await apiRequest.post(
        url: api.admin, 
        data: {
          'name': name, 
          'email': email, 
          'password': password,
          }).then((value) => getAdmins());
      emit(AddAdminSuccess());
    } on DioException catch (e) {
      emit(AddAdminError(e.response!.data['message']));
    } catch (e) {
      emit(AddAdminError(e.toString()));
    }
  }


  // delete admin
  void deleteAdmin({required String id}) async {
    try {
      emit(DeleteAdminLoading());
      await apiRequest.delete(url: '${api.admin}/$id').then((value) => getAdmins());
      emit(DeleteAdminSuccess());
    } on DioException catch (e) {
      emit(DeleteAdminError(e.response!.data['message']));
    } catch (e) {
      emit(DeleteAdminError(e.toString()));
    }
  }

  // update admin
  void updateAdmin ({
    required String name,
    required String email,
    required String password,
    required String id
  }) async {
    try {
      emit(UpdateAdminLoading());
      await apiRequest.put(
        url: '${api.admin}/$id', 
        data: {
          'name': name,
          'email': email,
          'password': password
        },
        ).then((value) => getAdmins());
        // getAdmins();
      emit(UpdateAdminSuccess());
    } on DioException catch (e) {
      emit(UpdateAdminError(e.response!.data['message']));
    } catch (e) {
      emit(UpdateAdminError(e.toString()));
    } 
  }


// -------------------------------------------------------------------------------
// parent

  // get parents
  List<ParentModel> parents = [];
  void getParents() async {
    try {
      emit(GetParentLoading());
      parents.clear();
      final response = await apiRequest.get(url: api.parent);
      for (var parent in response.data) {
        parents.add(ParentModel.fromJson(parent));
      }
      emit(GetParentSuccess());
    } on DioException catch (e) {
      emit(GetParentError(e.response!.data['message']));
    } catch (e) {
      emit(GetParentError(e.toString()));
    }
  }

  // add parent
  void addParent({required String name, required String email, required String password}) async {
    try {
      emit(AddParentLoading());
      await apiRequest.post(
        url: api.parent, 
        data: {
          'name': name, 
          'email': email, 
          'password': password,
          }).then((value) => getParents());
      emit(AddParentSuccess());
    } on DioException catch (e) {
      emit(AddParentError(e.response!.data['message']));
    } catch (e) {
      emit(AddParentError(e.toString()));
    }
  }


  // delete parent
  void deleteParent({required String id}) async {
    try {
      emit(DeleteParentLoading());
      await apiRequest.delete(url: '${api.parent}/$id').then((value) => getParents());
      emit(DeleteParentSuccess());
    } on DioException catch (e) {
      emit(DeleteParentError(e.response!.data['message']));
    } catch (e) {
      emit(DeleteParentError(e.toString()));
    }
  }

  // update parent
  void updateParent ({
    required String name,
    required String email,
    required String password,
    required String id
  }) async {
    try {
      emit(UpdateParentLoading());
      await apiRequest.put(
        url: '${api.parent}/$id', 
        data: {
          'name': name,
          'email': email,
          'password': password
        },
        ).then((value) => getParents());
      emit(UpdateParentSuccess());
    } on DioException catch (e) {
      emit(UpdateParentError(e.response!.data['message']));
    } catch (e) {
      emit(UpdateParentError(e.toString()));
    } 
  }



  // -------------------------------------------------------------------------------
// teacher

  // get teachers
  List<TeacherModel> teachers = [];
  void getTeachers() async {
    try {
      emit(GetTeacherLoading());
      teachers.clear();
      final response = await apiRequest.get(url: api.teacher);
      for (var teacher in response.data) {
        teachers.add(TeacherModel.fromJson(teacher));
      }
      emit(GetTeacherSuccess());
    } on DioException catch (e) {
      emit(GetTeacherError(e.response!.data['message']));
    } catch (e) {
      emit(GetTeacherError(e.toString()));
    }
  }

  // add teacher
  void addTeacher({required String name, required String email, required String password}) async {
    try {
      emit(AddTeacherLoading());
      await apiRequest.post(
        url: api.teacher, 
        data: {
          'name': name, 
          'email': email, 
          'password': password,
          }).then((value) => getTeachers());
      emit(AddTeacherSuccess());
    } on DioException catch (e) {
      emit(AddTeacherError(e.response!.data['message']));
    } catch (e) {
      emit(AddTeacherError(e.toString()));
    }
  }


  // delete teacher
  void deleteTeacher({required String id}) async {
    try {
      emit(DeleteTeacherLoading());
      await apiRequest.delete(url: '${api.teacher}/$id').then((value) => getTeachers());
      emit(DeleteTeacherSuccess());
    } on DioException catch (e) {
      emit(DeleteTeacherError(e.response!.data['message']));
    } catch (e) {
      emit(DeleteTeacherError(e.toString()));
    }
  }

  // update teacher
  void updateTeacher ({
    required String name,
    required String email,
    required String password,
    required String id
  }) async {
    try {
      emit(UpdateTeacherLoading());
      await apiRequest.put(
        url: '${api.teacher}/$id', 
        data: {
          'name': name,
          'email': email,
          'password': password
        },
        ).then((value) => getTeachers());
      emit(UpdateTeacherSuccess());
    } on DioException catch (e) {
      emit(UpdateTeacherError(e.response!.data['message']));
    } catch (e) {
      emit(UpdateTeacherError(e.toString()));
    } 
  }
}
