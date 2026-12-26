import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_email_template_args.dart';
import 'project_email_template_state.dart';

class ProjectEmailTemplate extends pulumi.CustomResource {
  /// The locale the template is for, such as en or pt-br. Changing this forces a new resource to be created.
  late final pulumi.Output<String> locale;

  /// The email's body, as plain text or HTML. Appwrite fills in placeholders such as {{user}}, {{project}} and {{redirect}} when it sends the email.
  late final pulumi.Output<String> message;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The email address replies go to, overriding the SMTP configuration's reply_to_email.
  late final pulumi.Output<String?> replyToEmail;

  /// The name replies go to, overriding the SMTP configuration's reply_to_name.
  late final pulumi.Output<String?> replyToName;

  /// The email address the email is sent from, overriding the SMTP configuration's sender_email.
  late final pulumi.Output<String?> senderEmail;

  /// The name the email is sent from, overriding the SMTP configuration's sender_name.
  late final pulumi.Output<String?> senderName;

  /// The email's subject.
  late final pulumi.Output<String> subject;

  /// The email the template is for: verification, magicSession, recovery, invitation, mfaChallenge, sessionAlert or otpSession. Changing this forces a new resource to be created.
  late final pulumi.Output<String> type;

  /// Creates a new [ProjectEmailTemplate].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProjectEmailTemplate]. {@macro pulumi_index_project_email_template_project_email_template_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProjectEmailTemplate(
    String name, {
    ProjectEmailTemplateArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectEmailTemplate:ProjectEmailTemplate',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    locale = registerOutput<String>('locale');
    message = registerOutput<String>('message');
    projectId = registerOutput<String>('projectId');
    replyToEmail = registerOutput<String?>('replyToEmail');
    replyToName = registerOutput<String?>('replyToName');
    senderEmail = registerOutput<String?>('senderEmail');
    senderName = registerOutput<String?>('senderName');
    subject = registerOutput<String>('subject');
    type = registerOutput<String>('type');
  }

  /// Gets an existing [ProjectEmailTemplate] resource's state with the given [name] and [id].
  static ProjectEmailTemplate get(
    String name,
    pulumi.Input<String> id, {
    ProjectEmailTemplateState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProjectEmailTemplate._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProjectEmailTemplate._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectEmailTemplate:ProjectEmailTemplate',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    locale = registerOutput<String>('locale');
    message = registerOutput<String>('message');
    projectId = registerOutput<String>('projectId');
    replyToEmail = registerOutput<String?>('replyToEmail');
    replyToName = registerOutput<String?>('replyToName');
    senderEmail = registerOutput<String?>('senderEmail');
    senderName = registerOutput<String?>('senderName');
    subject = registerOutput<String>('subject');
    type = registerOutput<String>('type');
  }

  /// Creates a typed reference to an existing [ProjectEmailTemplate] resource.
  ProjectEmailTemplate.reference(String urn)
    : super(
        'appwrite:index/projectEmailTemplate:ProjectEmailTemplate',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    locale = registerOutput<String>('locale');
    message = registerOutput<String>('message');
    projectId = registerOutput<String>('projectId');
    replyToEmail = registerOutput<String?>('replyToEmail');
    replyToName = registerOutput<String?>('replyToName');
    senderEmail = registerOutput<String?>('senderEmail');
    senderName = registerOutput<String?>('senderName');
    subject = registerOutput<String>('subject');
    type = registerOutput<String>('type');
  }
}
