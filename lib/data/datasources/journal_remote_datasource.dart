import 'package:dartz/dartz.dart';
import 'package:fath_school/core/constants/variables.dart';
import 'package:fath_school/data/datasources/auth_local_datasource.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class JournalRemoteDatasource {
  Future<Either<String, String>> addJournal(
      String date, String time ,String description, String image, String classLists) async {
    final authData = await AuthLocalDatasource().getAuthData();
    final url = Uri.parse('${Variables.baseUrl}/api/journal');
    final headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer ${authData?.token}',
    };

    var request = http.MultipartRequest('POST', url);

    request.headers.addAll(headers);
    request.fields['date'] = date;
    request.fields['time'] = time;
    request.fields['description'] = description;
    request.fields['img'] = image;
    // request.files.add(await http.MultipartFile.fromPath('img', image!.path));
    request.fields['class_lists'] = classLists;

    http.StreamedResponse response = await request.send();

    final String body = await response.stream.bytesToString();


    if (response.statusCode == 201) {
      return const Right('Journal added successfully');
    } else {
      return const Left('Failed to add journal');
    }
  }
}
