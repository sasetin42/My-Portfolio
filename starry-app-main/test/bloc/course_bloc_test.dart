import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:starry_app/app/app_state/domain/entities/course/course.dart';
import 'package:starry_app/app/app_state/domain/entities/teacher/teacher.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/course/data/repositories/course_repository_dev.dart';
import 'package:starry_app/features/course/ui/bloc/course_bloc.dart';

class MockCourseRepository extends Mock implements CourseRepositoryDev {}

void main() {
  late MockCourseRepository mockCourseRepository;

  setUp(() => mockCourseRepository = MockCourseRepository());

 final List<String> rawSchedule = [
  "2026-02-01T10:00:00",
  "2026-02-03T14:00:00",
  "2026-02-05T09:00:00",
];

final List<DateTime> schedule =
    rawSchedule.map(DateTime.parse).toList();
  final List<Course> courses = [
    Course(
      courseId: 3,
      title: "English Grammar",
      description: "sample description",
      headerUrl: "https://example.com/headers/john_smith_header.png",
      teacher: const Teacher(
        id: 3,
        fullName: "John DOwe",
        avatarUrl: "https://example.com/headers/john_smith_header.png",
      ),
      capacity: 4,
      level: CourseLevel.beginner,
      price: 20,
      schedule: schedule,
    ),
    Course(
      courseId: 4,
      title: "English Grammar",
      description: "sample description",
      headerUrl: "https://example.com/headers/john_smith_header.png",
      teacher: const Teacher(
        id: 3,
        fullName: "John DOwe",
        avatarUrl: "https://example.com/headers/john_smith_header.png",
      ),
      capacity: 4,
      level: CourseLevel.beginner,
      price: 20,
      schedule: schedule,
    ),
    Course(
      courseId: 5,
      title: "English Grammar",
      description: "sample description",
      headerUrl: "https://example.com/headers/john_smith_header.png",
      teacher: const Teacher(
        id: 3,
        fullName: "John DOwe",
        avatarUrl: "https://example.com/headers/john_smith_header.png",
      ),
      capacity: 4,
      level: CourseLevel.beginner,
      price: 20,
      schedule: schedule,
    ),
  ];

  blocTest<CourseBloc, CourseState>(
    'emits [loading, success] when repository returns Ok',
    build: () {
      when(
        () => mockCourseRepository.getAllCourses(),
      ).thenAnswer((_) async => Result.ok(courses));
      return CourseBloc(courseRepository: mockCourseRepository);
    },
    act: (bloc) => bloc.add(const CourseEvent.getAllCourses()),
    expect: () => [
      isA<CourseState>().having(
        (s) => s.statusAllCourses,
        'Status',
        OperationStatus.loading,
      ),
      isA<CourseState>()
          .having((s) => s.statusAllCourses, 'Status', OperationStatus.success)
          .having((s) => s.allCourses, 'Status', courses),
    ],
    verify: (bloc) {
      verify(() => mockCourseRepository.getAllCourses()).called(1);
    },
  );
}
