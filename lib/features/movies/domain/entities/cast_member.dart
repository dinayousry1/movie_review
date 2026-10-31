import 'package:equatable/equatable.dart';

class CastMember extends Equatable {
  const CastMember({required this.name, required this.character, this.photoUrl = ''});

  final String name;
  final String character;
  final String photoUrl;

  @override
  List<Object?> get props => [name, character, photoUrl];
}
