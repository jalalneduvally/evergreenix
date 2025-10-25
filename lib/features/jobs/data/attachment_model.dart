class Attachment {
  final int id;
  final String fileName;
  final String storageUrl;
  final String file;
  final String contentType;
  final int? jobCertificateId;
  final String? description;

  const Attachment({
    required this.id,
    required this.fileName,
    required this.storageUrl,
    required this.file,
    required this.contentType,
    this.jobCertificateId,
    this.description,
  });

  factory Attachment.fromJson(Map<String, dynamic> json) {
    return Attachment(
      id: json['id'] ?? 0,
      fileName: json['fileName']?.toString() ?? '',
      storageUrl: json['storageUrl']?.toString() ?? '',
      file: json['file']?.toString() ?? '',
      contentType: json['contentType']?.toString() ?? '',
      jobCertificateId: json['jobCertificateId'],
      description: json['description']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fileName': fileName,
      'storageUrl': storageUrl,
      'file': file,
      'contentType': contentType,
      'jobCertificateId': jobCertificateId,
      'description': description,
    };
  }

  @override
  String toString() {
    return 'Attachment(id: $id, fileName: $fileName, storageUrl: $storageUrl, contentType: $contentType)';
  }
}
