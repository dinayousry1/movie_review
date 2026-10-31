import '../../domain/entities/cast_member.dart';

class CastMemberModel extends CastMember {
  const CastMemberModel({required super.name, required super.character, super.photoUrl});

  factory CastMemberModel.fromMap(Map<String, dynamic> map) {
    return CastMemberModel(
      name: map['name'] as String? ?? '',
      character: map['character'] as String? ?? '',
      photoUrl: map['photoUrl'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'character': character,
        'photoUrl': photoUrl,
      };
}
