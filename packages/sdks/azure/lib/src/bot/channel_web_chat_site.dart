// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelWebChatSite({
  /// Is the endpoint parameters enabled for this site?
  final pulumi.Input<bool?>? endpointParametersEnabled,

  /// The name of the site.
  required final pulumi.Input<String> name,

  /// Is the storage site enabled for detailed logging? Defaults to `true`.
  final pulumi.Input<bool?>? storageEnabled,

  /// Is the user upload enabled for this site? Defaults to `true`.
  final pulumi.Input<bool?>? userUploadEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointParametersEnabled': ?endpointParametersEnabled,
      'name': name,
      'storageEnabled': ?storageEnabled,
      'userUploadEnabled': ?userUploadEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointParametersEnabled: pulumi.decodeOptionalInput(
        map['endpointParametersEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      storageEnabled: pulumi.decodeOptionalInput(
        map['storageEnabled'],
        pulumi.decodeBool,
      ),
      userUploadEnabled: pulumi.decodeOptionalInput(
        map['userUploadEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
