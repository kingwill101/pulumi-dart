// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// OS disk image.
class const OsDiskImageResponse({
  /// OS operating system type.
  required final pulumi.Input<String> operatingSystem,

  /// SAS key for source blob.
  required final pulumi.Input<String> sourceBlobSasUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operatingSystem': operatingSystem,
      'sourceBlobSasUri': sourceBlobSasUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operatingSystem: pulumi.decodeInput(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      sourceBlobSasUri: pulumi.decodeInput(
        map['sourceBlobSasUri'],
        pulumi.decodeString,
      ),
    );
  }
}
