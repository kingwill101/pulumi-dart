import 'package:pulumi/pulumi.dart' as pulumi;

/// MIME document parts for nodeadm configuration. This can be shell scripts, nodeadm configuration or any other user data compatible script.
///
/// See for more details: https://awslabs.github.io/amazon-eks-ami/nodeadm/.
class const NodeadmOptions({
  /// The actual content of the MIME document part, such as shell script code or nodeadm configuration. Must be compatible with the specified contentType.
  required final pulumi.Input<String> content,

  /// The MIME type of the content. Examples are `text/x-shellscript; charset="us-ascii"` for shell scripts, and `application/node.eks.aws` nodeadm configuration.
  required final pulumi.Input<String> contentType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': content, 'contentType': contentType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
    );
  }
}
