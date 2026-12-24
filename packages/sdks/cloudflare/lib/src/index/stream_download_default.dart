// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamDownloadDefault({
  /// Indicates the progress as a percentage between 0 and 100.
  final pulumi.Input<double?>? percentComplete,

  /// The status of a generated download.
  /// Available values: "ready", "inprogress", "error".
  final pulumi.Input<String?>? status,

  /// The URL to access the generated download.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentComplete': ?percentComplete,
      'status': ?status,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentComplete: pulumi.decodeOptionalInput(
        map['percentComplete'],
        pulumi.decodeNumber,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
