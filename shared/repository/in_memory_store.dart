import '../models/nsdc.dart';
import '../models/student.dart';
import '../models/message.dart';

class InMemoryStore {
  static final InMemoryStore _instance = InMemoryStore._internal();
  factory InMemoryStore() => _instance;
  InMemoryStore._internal();

  final List<Nsdc> nsdcs = [
    Nsdc(nsdcId: "1", name: "NSDC Delhi", location: "Delhi"),
    Nsdc(nsdcId: "2", name: "NSDC Mumbai", location: "Mumbai"),
  ];

  final List<Student> students = [];
  final List<Message> messages = [];

  bool isPhoneRegistered(String phone) {
    return students.any((s) => s.phoneNumber == phone);
  }

  void registerStudent(Student student) {
    final exists = students.any(
      (s) => s.phoneNumber == student.phoneNumber,
    );

    if (exists) {
      throw Exception("Phone number already registered");
    }

    students.add(student);
  }

  List<Student> studentsByNsdc(String nsdcId) {
    return students.where((s) => s.nsdcId == nsdcId).toList();
  }

  void sendMessage(Message message) {
    messages.add(message);
  }

  List<Message> getChat(String a, String b) {
    return messages
        .where(
          (m) =>
              (m.from == a && m.to == b) ||
              (m.from == b && m.to == a),
        )
        .toList();
  }
}

final InMemoryStore repository = InMemoryStore();

