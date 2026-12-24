// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_reference_response.dart';

/// An opaque binary blob file to install on the device before the test starts.
class const ObbFileResponse({
  /// Opaque Binary Blob (OBB) file(s) to install on the device.
  required final pulumi.Input<FileReferenceResponse> obb,

  /// OBB file name which must conform to the format as specified by Android e.g. [main|patch].0300110.com.example.android.obb which will be installed into \/Android/obb/\/ on the device.
  required final pulumi.Input<String> obbFileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'obb':
          pulumi.Input.mapInputValue<
            FileReferenceResponse,
            Map<String, dynamic>
          >(obb, (value) => value.toMap()),
      'obbFileName': obbFileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      obb: pulumi.decodeObjectInput(map['obb'], FileReferenceResponse.fromMap),
      obbFileName: pulumi.decodeInput(map['obbFileName'], pulumi.decodeString),
    );
  }
}
