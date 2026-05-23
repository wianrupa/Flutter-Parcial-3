import 'package:imagenes_api/presentation/providers/chat_provider.dart';

class YesNoModel {
  final String image;

  YesNoModel({required this.image});

  // Mapea el mapa JSON
  factory YesNoModel.fromJsonMap(Map<String, dynamic> json) =>
      YesNoModel(image: json["image"]);

  Message toMessageEntity() =>
      Message(text: '', fromWho: MessageSender.her, imageUrl: image);
}
