import 'package:hive/hive.dart';

part 'user_profile.g.dart';

@HiveType(typeId: 1)
class UserProfile extends HiveObject {
  @HiveField(0)
  String nome;

  @HiveField(1)
  String email;

  @HiveField(2)
  DateTime dataCadastro;

  @HiveField(3)
  int pontuacao;

  UserProfile({
    required this.nome,
    required this.email,
    required this.dataCadastro,
    this.pontuacao = 0,
  });
}