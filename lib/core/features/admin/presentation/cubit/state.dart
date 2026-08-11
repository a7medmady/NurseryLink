abstract class AdminState {}

// initial
class AdminInitial extends AdminState {}

// change screen
class ChangeScreen extends AdminState {}

//-----------------------------------------------------------------
//get admins
class GetAdminLoading extends AdminState {}
class GetAdminSuccess extends AdminState {}
class GetAdminError extends AdminState {
  final String message;
  GetAdminError(this.message);
}

//delete admin
class DeleteAdminLoading extends AdminState {}
class DeleteAdminSuccess extends AdminState {}
class DeleteAdminError extends AdminState {
  final String message;
  DeleteAdminError(this.message);
}

//add admin
class AddAdminLoading extends AdminState {}
class AddAdminSuccess extends AdminState {}
class AddAdminError extends AdminState {
  final String message;
  AddAdminError(this.message);
}

//update admin
class UpdateAdminLoading extends AdminState {}
class UpdateAdminSuccess extends AdminState {}
class UpdateAdminError extends AdminState {
  final String message;
  UpdateAdminError(this.message);
}

// ---------------------------------------------------------------------
//get parents
class GetParentLoading extends AdminState {}
class GetParentSuccess extends AdminState {}
class GetParentError extends AdminState {
  final String message;
  GetParentError(this.message);
}

//delete parent
class DeleteParentLoading extends AdminState {}
class DeleteParentSuccess extends AdminState {}
class DeleteParentError extends AdminState {
  final String message;
  DeleteParentError(this.message);
}

//add parent
class AddParentLoading extends AdminState {}
class AddParentSuccess extends AdminState {}
class AddParentError extends AdminState {
  final String message;
  AddParentError(this.message);
}

//update admin
class UpdateParentLoading extends AdminState {}
class UpdateParentSuccess extends AdminState {}
class UpdateParentError extends AdminState {
  final String message;
  UpdateParentError(this.message);
}


// ---------------------------------------------------------------------
//get teachers
class GetTeacherLoading extends AdminState {}
class GetTeacherSuccess extends AdminState {}
class GetTeacherError extends AdminState {
  final String message;
  GetTeacherError(this.message);
}

//delete teacher
class DeleteTeacherLoading extends AdminState {}
class DeleteTeacherSuccess extends AdminState {}
class DeleteTeacherError extends AdminState {
  final String message;
  DeleteTeacherError(this.message);
}

//add teacher
class AddTeacherLoading extends AdminState {}
class AddTeacherSuccess extends AdminState {}
class AddTeacherError extends AdminState {
  final String message;
  AddTeacherError(this.message);
}

//update teacher
class UpdateTeacherLoading extends AdminState {}
class UpdateTeacherSuccess extends AdminState {}
class UpdateTeacherError extends AdminState {
  final String message;
  UpdateTeacherError(this.message);
}

