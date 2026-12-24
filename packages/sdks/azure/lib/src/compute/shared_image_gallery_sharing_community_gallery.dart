// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SharedImageGallerySharingCommunityGallery({
  /// The End User Licence Agreement for the Shared Image Gallery. Changing this forces a new resource to be created.
  required final pulumi.Input<String> eula,

  /// Specifies the name of the Shared Image Gallery. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Prefix of the community public name for the Shared Image Gallery. Changing this forces a new resource to be created.
  required final pulumi.Input<String> prefix,

  /// Email of the publisher for the Shared Image Gallery. Changing this forces a new resource to be created.
  required final pulumi.Input<String> publisherEmail,

  /// URI of the publisher for the Shared Image Gallery. Changing this forces a new resource to be created.
  required final pulumi.Input<String> publisherUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eula': eula,
      'name': ?name,
      'prefix': prefix,
      'publisherEmail': publisherEmail,
      'publisherUri': publisherUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eula: pulumi.decodeInput(map['eula'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      publisherEmail: pulumi.decodeInput(
        map['publisherEmail'],
        pulumi.decodeString,
      ),
      publisherUri: pulumi.decodeInput(
        map['publisherUri'],
        pulumi.decodeString,
      ),
    );
  }
}
