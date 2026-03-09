import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
// import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/about_teacher/data/model/teacher_api_model.dart';
import 'package:starry_app/features/course/data/models/course_api_model.dart';
import 'package:starry_app/features/course/data/repositories/course_repository_dev.dart';
import 'package:starry_app/features/course/data/services/course_api_client.dart';

class MockCourseApiClient extends Mock implements CourseApiClient {}

void main() {
  late MockCourseApiClient mockCourseApiClient;
  late CourseRepositoryDev courseRepository;

  setUp(() {
    mockCourseApiClient = MockCourseApiClient();
    courseRepository = CourseRepositoryDev(
      courseApiClient: mockCourseApiClient,
    );
  });

  test('Fetch all the courses', () async {
    final apiCourse = [
      const CourseApiModel(
        courseId: 1,
        title: "English Grammar Basics",
        description:
            "Learn essential grammar rules and improve sentence construction.",
        level: "easy",
        teacher: TeacherApiModel(
          teacherId: 101,
          teacherFullName: "John Smith",
          avatarUrl: "https://example.com/avatars/john_smith.png",
        ),
        headerUrl: "https://example.com/headers/john_smith_header.png",
        capacity: 20,
        enrolledCount: 5,
        status: "open",
        price: 49.99,
        currency: "points",
        schedules: [
          "2026-02-01T10:00:00",
          "2026-02-03T14:00:00",
          "2026-02-05T09:00:00",
        ],
      ),
      const CourseApiModel(
        courseId: 3,
        title: "English Grammar Advanced",
        description:
            "Learn essential grammar rules and improve sentence construction.",
        level: "hard",
        teacher: TeacherApiModel(
          teacherId: 102,
          teacherFullName: "John Lyod",
          avatarUrl: "https://example.com/avatars/john_smith.png",
        ),
        headerUrl: "https://example.com/headers/john_smith_header.png",
        capacity: 10,
        enrolledCount: 2,
        status: "open",
        price: 49.99,
        currency: "points",
        schedules: [
          "2026-02-01T10:00:00",
          "2026-02-03T14:00:00",
          "2026-02-05T09:00:00",
        ],
      ),
    ];

    when(
      () => mockCourseApiClient.getAllCourses(),
    ).thenAnswer((_) async => Result.ok(apiCourse));

    final result = await courseRepository.getAllCourses();

    // switch (result) {
    //   case Ok():
    //     appLogger.i(result.value.map((e) => e.toString(),));

    //   case Error():
    //     appLogger.w(result.error.message);
    // }

    //Assert
    expect(result is Ok, true);
    expect(switch (result) {
      Ok(:final value) => value.length,
      Error() => 0,
    }, 2);
    expect(switch (result) {
      Ok(:final value) => value[0].courseId,
      Error() => 0,
    }, 1);
    expect(switch (result) {
      Ok(:final value) => value[1].courseId,
      Error() => 0,
    }, 3);

    verify(() => mockCourseApiClient.getAllCourses()).called(1);
  });
}
