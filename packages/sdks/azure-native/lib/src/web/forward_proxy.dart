// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'forward_proxy_convention.dart';

/// The configuration settings of a forward proxy used to make the requests.
class const ForwardProxy({
  /// The convention used to determine the url of the request made.
  final pulumi.Input<ForwardProxyConvention?>? convention,

  /// The name of the header containing the host of the request.
  final pulumi.Input<String?>? customHostHeaderName,

  /// The name of the header containing the scheme of the request.
  final pulumi.Input<String?>? customProtoHeaderName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'convention':
          ?pulumi.Input.mapOptionalInputValue<ForwardProxyConvention, String>(
            convention,
            (value) => value.wireValue,
          ),
      'customHostHeaderName': ?customHostHeaderName,
      'customProtoHeaderName': ?customProtoHeaderName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      convention: pulumi.decodeEnumOptionalInput(
        map['convention'],
        ForwardProxyConvention.fromValue,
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
