import 'dart:convert';

class QrInOutRequestModel {
    final String? qrCodeId;

    QrInOutRequestModel({
        this.qrCodeId,
    });

    QrInOutRequestModel copyWith({
        String? qrCodeId,
    }) => 
        QrInOutRequestModel(
            qrCodeId: qrCodeId ?? this.qrCodeId,
        );

    factory QrInOutRequestModel.fromJson(String str) => QrInOutRequestModel.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory QrInOutRequestModel.fromMap(Map<String, dynamic> json) => QrInOutRequestModel(
        qrCodeId: json["qr_code_id"],
    );

    Map<String, dynamic> toMap() => {
        "qr_code_id": qrCodeId,
    };
}
