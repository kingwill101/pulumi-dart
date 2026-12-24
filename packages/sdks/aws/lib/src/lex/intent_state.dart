// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'intent_conclusion_statement.dart';
import 'intent_confirmation_prompt.dart';
import 'intent_dialog_code_hook.dart';
import 'intent_follow_up_prompt.dart';
import 'intent_fulfillment_activity.dart';
import 'intent_rejection_statement.dart';
import 'intent_slot.dart';

/// Input properties used for looking up and filtering Intent resources.
class const IntentState({
  /// The ARN of the Lex intent.
  final pulumi.Input<String?>? arn,

  /// Checksum identifying the version of the intent that was created. The checksum is not
  /// included as an argument because the resource will add it automatically when updating the intent.
  final pulumi.Input<String?>? checksum,

  /// The statement that you want Amazon Lex to convey to the user
  /// after the intent is successfully fulfilled by the Lambda function. This element is relevant only if
  /// you provide a Lambda function in the `fulfillmentActivity`. If you return the intent to the client
  /// application, you can't specify this element. The `followUpPrompt` and `conclusionStatement` are
  /// mutually exclusive. You can specify only one. Attributes are documented under statement.
  final pulumi.Input<IntentConclusionStatement?>? conclusionStatement,

  /// Prompts the user to confirm the intent. This question should
  /// have a yes or no answer. You you must provide both the `rejectionStatement` and `confirmationPrompt`,
  /// or neither. Attributes are documented under prompt.
  final pulumi.Input<IntentConfirmationPrompt?>? confirmationPrompt,

  /// Determines if a new slot type version is created when the initial
  /// resource is created and on each update. Defaults to `false`.
  final pulumi.Input<bool?>? createVersion,

  /// The date when the intent version was created.
  final pulumi.Input<String?>? createdDate,

  /// A description of the intent. Must be less than or equal to 200 characters in length.
  final pulumi.Input<String?>? description,

  /// Specifies a Lambda function to invoke for each user input. You can
  /// invoke this Lambda function to personalize user interaction. Attributes are documented under code_hook.
  final pulumi.Input<IntentDialogCodeHook?>? dialogCodeHook,

  /// Amazon Lex uses this prompt to solicit additional activity after
  /// fulfilling an intent. For example, after the OrderPizza intent is fulfilled, you might prompt the
  /// user to order a drink. The `followUpPrompt` field and the `conclusionStatement` field are mutually
  /// exclusive. You can specify only one. Attributes are documented under follow_up_prompt.
  final pulumi.Input<IntentFollowUpPrompt?>? followUpPrompt,

  /// Describes how the intent is fulfilled. For example, after a
  /// user provides all of the information for a pizza order, `fulfillmentActivity` defines how the bot
  /// places an order with a local pizza store. Attributes are documented under fulfillment_activity.
  final pulumi.Input<IntentFulfillmentActivity?>? fulfillmentActivity,

  /// The date when the $LATEST version of this intent was updated.
  final pulumi.Input<String?>? lastUpdatedDate,

  /// The name of the intent, not case sensitive. Must be less than or equal to 100 characters in length.
  final pulumi.Input<String?>? name,

  /// A unique identifier for the built-in intent to base this
  /// intent on. To find the signature for an intent, see
  /// [Standard Built-in Intents](https://developer.amazon.com/public/solutions/alexa/alexa-skills-kit/docs/built-in-intent-ref/standard-intents)
  /// in the Alexa Skills Kit.
  final pulumi.Input<String?>? parentIntentSignature,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// When the user answers "no" to the question defined in
  /// `confirmationPrompt`, Amazon Lex responds with this statement to acknowledge that the intent was
  /// canceled. You must provide both the `rejectionStatement` and the `confirmationPrompt`, or neither.
  /// Attributes are documented under statement.
  final pulumi.Input<IntentRejectionStatement?>? rejectionStatement,

  /// An array of utterances (strings) that a user might say to signal
  /// the intent. For example, "I want {PizzaSize} pizza", "Order {Quantity} {PizzaSize} pizzas".
  /// In each utterance, a slot name is enclosed in curly braces. Must have between 1 and 10 items in the list, and each item must be less than or equal to 200 characters in length.
  final pulumi.Input<List<String>?>? sampleUtterances,

  /// An list of intent slots. At runtime, Amazon Lex elicits required slot values
  /// from the user using prompts defined in the slots. Attributes are documented under slot.
  final pulumi.Input<List<IntentSlot>?>? slots,

  /// The version of the bot.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'checksum': ?checksum,
      'conclusionStatement':
          ?pulumi.Input.mapOptionalInputValue<
            IntentConclusionStatement,
            Map<String, dynamic>
          >(conclusionStatement, (value) => value.toMap()),
      'confirmationPrompt':
          ?pulumi.Input.mapOptionalInputValue<
            IntentConfirmationPrompt,
            Map<String, dynamic>
          >(confirmationPrompt, (value) => value.toMap()),
      'createVersion': ?createVersion,
      'createdDate': ?createdDate,
      'description': ?description,
      'dialogCodeHook':
          ?pulumi.Input.mapOptionalInputValue<
            IntentDialogCodeHook,
            Map<String, dynamic>
          >(dialogCodeHook, (value) => value.toMap()),
      'followUpPrompt':
          ?pulumi.Input.mapOptionalInputValue<
            IntentFollowUpPrompt,
            Map<String, dynamic>
          >(followUpPrompt, (value) => value.toMap()),
      'fulfillmentActivity':
          ?pulumi.Input.mapOptionalInputValue<
            IntentFulfillmentActivity,
            Map<String, dynamic>
          >(fulfillmentActivity, (value) => value.toMap()),
      'lastUpdatedDate': ?lastUpdatedDate,
      'name': ?name,
      'parentIntentSignature': ?parentIntentSignature,
      'region': ?region,
      'rejectionStatement':
          ?pulumi.Input.mapOptionalInputValue<
            IntentRejectionStatement,
            Map<String, dynamic>
          >(rejectionStatement, (value) => value.toMap()),
      'sampleUtterances': ?sampleUtterances,
      'slots':
          ?pulumi.Input.mapOptionalInputValue<
            List<IntentSlot>,
            List<Map<String, dynamic>>
          >(
            slots,
            (value) =>
                pulumi.Input.encodeList<IntentSlot, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      checksum: pulumi.decodeOptionalInput(
        map['checksum'],
        pulumi.decodeString,
      ),
      conclusionStatement: pulumi.decodeOptionalObjectInput(
        map['conclusionStatement'],
        IntentConclusionStatement.fromMap,
      ),
      confirmationPrompt: pulumi.decodeOptionalObjectInput(
        map['confirmationPrompt'],
        IntentConfirmationPrompt.fromMap,
      ),
      createVersion: pulumi.decodeOptionalInput(
        map['createVersion'],
        pulumi.decodeBool,
      ),
      createdDate: pulumi.decodeOptionalInput(
        map['createdDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dialogCodeHook: pulumi.decodeOptionalObjectInput(
        map['dialogCodeHook'],
        IntentDialogCodeHook.fromMap,
      ),
      followUpPrompt: pulumi.decodeOptionalObjectInput(
        map['followUpPrompt'],
        IntentFollowUpPrompt.fromMap,
      ),
      fulfillmentActivity: pulumi.decodeOptionalObjectInput(
        map['fulfillmentActivity'],
        IntentFulfillmentActivity.fromMap,
      ),
      lastUpdatedDate: pulumi.decodeOptionalInput(
        map['lastUpdatedDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentIntentSignature: pulumi.decodeOptionalInput(
        map['parentIntentSignature'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rejectionStatement: pulumi.decodeOptionalObjectInput(
        map['rejectionStatement'],
        IntentRejectionStatement.fromMap,
      ),
      sampleUtterances: pulumi.decodeOptionalInput(
        map['sampleUtterances'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      slots: pulumi.decodeOptionalInput(
        map['slots'],
        (value) => pulumi.decodeObjectList(value, IntentSlot.fromMap),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
