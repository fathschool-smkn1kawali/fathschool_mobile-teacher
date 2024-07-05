import 'dart:convert';

class QrInOutRequestModel {
    final int? classListsId;

    QrInOutRequestModel({
        this.classListsId,
    });

    QrInOutRequestModel copyWith({
        int? classListsId,
    }) => 
        QrInOutRequestModel(
            classListsId: classListsId ?? this.classListsId,
        );

    factory QrInOutRequestModel.fromJson(String str) => QrInOutRequestModel.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory QrInOutRequestModel.fromMap(Map<String, dynamic> json) => QrInOutRequestModel(
        classListsId: json["class_lists_id"],
    );

    Map<String, dynamic> toMap() => {
        "class_lists_id": classListsId,
    };
}
