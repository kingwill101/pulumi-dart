// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of a forward proxy used to make the requests.
class const ForwardProxyResponse({
  /// The convention used to determine the url of the request made.
  final pulumi.Input<String?>? convention,

  /// The name of the header containing the host of the request.
  final pulumi.Input<String?>? customHostHeaderName,

  /// The name of the header containing the scheme of the request.
  final pulumi.Input<String?>? customProtoHeaderName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'convention': ?convention,
      'customHostHeaderName': ?customHostHeaderName,
      'customProtoHeaderName': ?customProtoHeaderName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      convention: pulumi.decodeOptionalInput(
        map['convention'],
        pulumi.decodeString,
      ),
      customHostHeaderName: pulumi.decodeOptionalInput(
        map['customHostHeaderName'],
        pulumi.decodeString,
      ),
      customProtoHeaderName: pulumi.decodeOptionalInput(
        map['customProtoHeaderName'],
        pulumi.decodeString,
      ),
    );
  }
}
