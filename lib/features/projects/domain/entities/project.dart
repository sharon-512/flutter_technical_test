import 'package:equatable/equatable.dart';

class Project extends Equatable {
  const Project({required this.id, required this.name, required this.description});

  final String id;
  final String name;
  final String description;

  Project copyWith({String? id, String? name, String? description}) {
    return Project(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
    );
  }

  @override
  List<Object?> get props => <Object?>[id, name, description];
}
