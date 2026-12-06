import 'package:my_nasa_insights/core/constants/student_info.dart';
import 'package:my_nasa_insights/features/home/application/get_assigned_api_use_case.dart';
import 'package:my_nasa_insights/features/home/domain/assigned_api.dart';

class HomeViewModel {
  final GetAssignedApiUseCase _getAssignedApi;

  HomeViewModel({required GetAssignedApiUseCase getAssignedApi})
      : _getAssignedApi = getAssignedApi;

  String get fullName => StudentInfo.fullName;
  String get studentCode => StudentInfo.code;

  AssignedApiResult get assignedApi => _getAssignedApi.execute(StudentInfo.code);
}
