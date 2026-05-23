import 'package:dio/dio.dart';
import 'package:imagenes_api/infrastructure/models/fake_store_api_model.dart';
import 'package:imagenes_api/presentation/providers/chat_provider.dart';

class GetYesNoAnswer {
  final _dio = Dio();

  //  recibe el String para buscar el producto
  Future<Message> getAnswer(String productQuery) async {
    // 1. Consultamos la lista completa de productos
    final response = await _dio.get('https://fakestoreapi.com/products');
    final List<dynamic> products = response.data;

    final query = productQuery.toLowerCase().trim();

    // 2. Buscamos el producto que coincida con el nombre puesto en el chat
    final foundProduct = products.firstWhere(
      (item) => item['title'].toString().toLowerCase().contains(query),
      orElse: () => null,
    );

    // 3. Si existe, usamos el modelo de la carpeta infrastructure
    if (foundProduct != null) {
      final yesNoModel = YesNoModel.fromJsonMap(foundProduct);
      return yesNoModel.toMessageEntity();
    }

    // 4. Si no se encuentra, retornamos un mensaje de error limpio
    return Message(text: 'Producto no encontrado ', fromWho: MessageSender.her);
  }
}
