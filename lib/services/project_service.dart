import '../models/project_data.dart';

class ProjectService {
  // Service for handling project-related operations
  static Future<ProjectData?> getProjectById(String projectId) async {
    // Simulate API call delay
    await Future.delayed(const Duration(milliseconds: 500));
    return ProjectRepository.getProject(projectId);
  }

  static Future<List<ProjectData>> getAllProjects() async {
    // Simulate API call delay
    await Future.delayed(const Duration(milliseconds: 300));
    return ProjectRepository.getAllProjects();
  }

  // Method to submit project files (for future backend integration)
  static Future<bool> submitProjectFile({
    required String projectId,
    required String userId,
    required String fileName,
    required String fileContent,
    required String fileType, // 'python', 'text', etc.
  }) async {
    // TODO: Implement API call to submit project files
    // This is prepared for backend integration
    
    final projectSubmission = {
      'project_id': projectId,
      'user_id': userId,
      'file_name': fileName,
      'file_content': fileContent,
      'file_type': fileType,
      'submitted_at': DateTime.now().toIso8601String(),
    };

    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 1500));
    
    // For now, always return success
    // In real implementation, this would make HTTP request to backend
    print('Project file submitted: ${projectSubmission['file_name']}');
    return true;
  }

  // Method to get user's project submissions (for future backend integration)
  static Future<List<Map<String, dynamic>>> getUserProjectSubmissions(String userId) async {
    // TODO: Implement API call to get user's project submissions
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Mock data for now
    return [
      {
        'project_id': 'calculator',
        'project_title': 'Aplikasi Kalkulator',
        'status': 'completed',
        'submitted_at': '2024-01-16T09:15:00Z',
        'grade': 'A',
      },
      {
        'project_id': 'cashier',
        'project_title': 'Kasir Restoran',
        'status': 'in_progress',
        'submitted_at': null,
        'grade': null,
      },
    ];
  }

  // Method to update project step completion
  static Future<bool> updateProjectStep({
    required String projectId,
    required String userId,
    required int stepIndex,
    required bool isCompleted,
  }) async {
    // TODO: Implement API call to update project step
    await Future.delayed(const Duration(milliseconds: 300));
    
    print('Project step updated: $projectId, step $stepIndex, completed: $isCompleted');
    return true;
  }
}
