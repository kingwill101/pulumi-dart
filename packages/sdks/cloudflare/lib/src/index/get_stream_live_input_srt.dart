// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStreamLiveInputSrt({
  /// The secret key to use when streaming via SRT to a live input.
  required final pulumi.Input<String> passphrase,

  /// The identifier of the live input to use when streaming via SRT.
  required final pulumi.Input<String> streamId,

  /// The SRT URL you provide to the broadcaster, which they stream live video to.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'passphrase': passphrase,
      'streamId': streamId,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passphrase: pulumi.decodeInput(map['passphrase'], pulumi.decodeString),
      streamId: pulumi.decodeInput(map['streamId'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
