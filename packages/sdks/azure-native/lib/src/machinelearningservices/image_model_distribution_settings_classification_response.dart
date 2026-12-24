// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Distribution expressions to sweep over values of model settings.
/// &lt;example&gt;
/// Some examples are:
/// ```
/// ModelName = "choice('seresnext', 'resnest50')";
/// LearningRate = "uniform(0.001, 0.01)";
/// LayersToFreeze = "choice(0, 2)";
/// ```</example>
/// For more details on how to compose distribution expressions please check the documentation:
/// https://docs.microsoft.com/en-us/azure/machine-learning/how-to-tune-hyperparameters
/// For more information on the available settings please visit the official documentation:
/// https://docs.microsoft.com/en-us/azure/machine-learning/how-to-auto-train-image-models.
class const ImageModelDistributionSettingsClassificationResponse({
  /// Enable AMSGrad when optimizer is 'adam' or 'adamw'.
  final pulumi.Input<String?>? amsGradient,

  /// Settings for using Augmentations.
  final pulumi.Input<String?>? augmentations,

  /// Value of 'beta1' when optimizer is 'adam' or 'adamw'. Must be a float in the range [0, 1].
  final pulumi.Input<String?>? beta1,

  /// Value of 'beta2' when optimizer is 'adam' or 'adamw'. Must be a float in the range [0, 1].
  final pulumi.Input<String?>? beta2,

  /// Whether to use distributer training.
  final pulumi.Input<String?>? distributed,

  /// Enable early stopping logic during training.
  final pulumi.Input<String?>? earlyStopping,

  /// Minimum number of epochs or validation evaluations to wait before primary metric improvement
  /// is tracked for early stopping. Must be a positive integer.
  final pulumi.Input<String?>? earlyStoppingDelay,

  /// Minimum number of epochs or validation evaluations with no primary metric improvement before
  /// the run is stopped. Must be a positive integer.
  final pulumi.Input<String?>? earlyStoppingPatience,

  /// Enable normalization when exporting ONNX model.
  final pulumi.Input<String?>? enableOnnxNormalization,

  /// Frequency to evaluate validation dataset to get metric scores. Must be a positive integer.
  final pulumi.Input<String?>? evaluationFrequency,

  /// Gradient accumulation means running a configured number of "GradAccumulationStep" steps without
  /// updating the model weights while accumulating the gradients of those steps, and then using
  /// the accumulated gradients to compute the weight updates. Must be a positive integer.
  final pulumi.Input<String?>? gradientAccumulationStep,

  /// Number of layers to freeze for the model. Must be a positive integer.
  /// For instance, passing 2 as value for 'seresnext' means
  /// freezing layer0 and layer1. For a full list of models supported and details on layer freeze, please
  /// see: https://docs.microsoft.com/en-us/azure/machine-learning/how-to-auto-train-image-models.
  final pulumi.Input<String?>? layersToFreeze,

  /// Initial learning rate. Must be a float in the range [0, 1].
  final pulumi.Input<String?>? learningRate,

  /// Type of learning rate scheduler. Must be 'warmup_cosine' or 'step'.
  final pulumi.Input<String?>? learningRateScheduler,

  /// Name of the model to use for training.
  /// For more information on the available models please visit the official documentation:
  /// https://docs.microsoft.com/en-us/azure/machine-learning/how-to-auto-train-image-models.
  final pulumi.Input<String?>? modelName,

  /// Value of momentum when optimizer is 'sgd'. Must be a float in the range [0, 1].
  final pulumi.Input<String?>? momentum,

  /// Enable nesterov when optimizer is 'sgd'.
  final pulumi.Input<String?>? nesterov,

  /// Number of training epochs. Must be a positive integer.
  final pulumi.Input<String?>? numberOfEpochs,

  /// Number of data loader workers. Must be a non-negative integer.
  final pulumi.Input<String?>? numberOfWorkers,

  /// Type of optimizer. Must be either 'sgd', 'adam', or 'adamw'.
  final pulumi.Input<String?>? optimizer,

  /// Random seed to be used when using deterministic training.
  final pulumi.Input<String?>? randomSeed,

  /// Value of gamma when learning rate scheduler is 'step'. Must be a float in the range [0, 1].
  final pulumi.Input<String?>? stepLRGamma,

  /// Value of step size when learning rate scheduler is 'step'. Must be a positive integer.
  final pulumi.Input<String?>? stepLRStepSize,

  /// Training batch size. Must be a positive integer.
  final pulumi.Input<String?>? trainingBatchSize,

  /// Image crop size that is input to the neural network for the training dataset. Must be a positive integer.
  final pulumi.Input<String?>? trainingCropSize,

  /// Validation batch size. Must be a positive integer.
  final pulumi.Input<String?>? validationBatchSize,

  /// Image crop size that is input to the neural network for the validation dataset. Must be a positive integer.
  final pulumi.Input<String?>? validationCropSize,

  /// Image size to which to resize before cropping for validation dataset. Must be a positive integer.
  final pulumi.Input<String?>? validationResizeSize,

  /// Value of cosine cycle when learning rate scheduler is 'warmup_cosine'. Must be a float in the range [0, 1].
  final pulumi.Input<String?>? warmupCosineLRCycles,

  /// Value of warmup epochs when learning rate scheduler is 'warmup_cosine'. Must be a positive integer.
  final pulumi.Input<String?>? warmupCosineLRWarmupEpochs,

  /// Value of weight decay when optimizer is 'sgd', 'adam', or 'adamw'. Must be a float in the range[0, 1].
  final pulumi.Input<String?>? weightDecay,

  /// Weighted loss. The accepted values are 0 for no weighted loss.
  /// 1 for weighted loss with sqrt.(class_weights). 2 for weighted loss with class_weights. Must be 0 or 1 or 2.
  final pulumi.Input<String?>? weightedLoss,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amsGradient': ?amsGradient,
      'augmentations': ?augmentations,
      'beta1': ?beta1,
      'beta2': ?beta2,
      'distributed': ?distributed,
      'earlyStopping': ?earlyStopping,
      'earlyStoppingDelay': ?earlyStoppingDelay,
      'earlyStoppingPatience': ?earlyStoppingPatience,
      'enableOnnxNormalization': ?enableOnnxNormalization,
      'evaluationFrequency': ?evaluationFrequency,
      'gradientAccumulationStep': ?gradientAccumulationStep,
      'layersToFreeze': ?layersToFreeze,
      'learningRate': ?learningRate,
      'learningRateScheduler': ?learningRateScheduler,
      'modelName': ?modelName,
      'momentum': ?momentum,
      'nesterov': ?nesterov,
      'numberOfEpochs': ?numberOfEpochs,
      'numberOfWorkers': ?numberOfWorkers,
      'optimizer': ?optimizer,
      'randomSeed': ?randomSeed,
      'stepLRGamma': ?stepLRGamma,
      'stepLRStepSize': ?stepLRStepSize,
      'trainingBatchSize': ?trainingBatchSize,
      'trainingCropSize': ?trainingCropSize,
      'validationBatchSize': ?validationBatchSize,
      'validationCropSize': ?validationCropSize,
      'validationResizeSize': ?validationResizeSize,
      'warmupCosineLRCycles': ?warmupCosineLRCycles,
      'warmupCosineLRWarmupEpochs': ?warmupCosineLRWarmupEpochs,
      'weightDecay': ?weightDecay,
      'weightedLoss': ?weightedLoss,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amsGradient: pulumi.decodeOptionalInput(
        map['amsGradient'],
        pulumi.decodeString,
      ),
      augmentations: pulumi.decodeOptionalInput(
        map['augmentations'],
        pulumi.decodeString,
      ),
      beta1: pulumi.decodeOptionalInput(map['beta1'], pulumi.decodeString),
      beta2: pulumi.decodeOptionalInput(map['beta2'], pulumi.decodeString),
      distributed: pulumi.decodeOptionalInput(
        map['distributed'],
        pulumi.decodeString,
      ),
      earlyStopping: pulumi.decodeOptionalInput(
        map['earlyStopping'],
        pulumi.decodeString,
      ),
      earlyStoppingDelay: pulumi.decodeOptionalInput(
        map['earlyStoppingDelay'],
        pulumi.decodeString,
      ),
      earlyStoppingPatience: pulumi.decodeOptionalInput(
        map['earlyStoppingPatience'],
        pulumi.decodeString,
      ),
      enableOnnxNormalization: pulumi.decodeOptionalInput(
        map['enableOnnxNormalization'],
        pulumi.decodeString,
      ),
      evaluationFrequency: pulumi.decodeOptionalInput(
        map['evaluationFrequency'],
        pulumi.decodeString,
      ),
      gradientAccumulationStep: pulumi.decodeOptionalInput(
        map['gradientAccumulationStep'],
        pulumi.decodeString,
      ),
      layersToFreeze: pulumi.decodeOptionalInput(
        map['layersToFreeze'],
        pulumi.decodeString,
      ),
      learningRate: pulumi.decodeOptionalInput(
        map['learningRate'],
        pulumi.decodeString,
      ),
      learningRateScheduler: pulumi.decodeOptionalInput(
        map['learningRateScheduler'],
        pulumi.decodeString,
      ),
      modelName: pulumi.decodeOptionalInput(
        map['modelName'],
        pulumi.decodeString,
      ),
      momentum: pulumi.decodeOptionalInput(
        map['momentum'],
        pulumi.decodeString,
      ),
      nesterov: pulumi.decodeOptionalInput(
        map['nesterov'],
        pulumi.decodeString,
      ),
      numberOfEpochs: pulumi.decodeOptionalInput(
        map['numberOfEpochs'],
        pulumi.decodeString,
      ),
      numberOfWorkers: pulumi.decodeOptionalInput(
        map['numberOfWorkers'],
        pulumi.decodeString,
      ),
      optimizer: pulumi.decodeOptionalInput(
        map['optimizer'],
        pulumi.decodeString,
      ),
      randomSeed: pulumi.decodeOptionalInput(
        map['randomSeed'],
        pulumi.decodeString,
      ),
      stepLRGamma: pulumi.decodeOptionalInput(
        map['stepLRGamma'],
        pulumi.decodeString,
      ),
      stepLRStepSize: pulumi.decodeOptionalInput(
        map['stepLRStepSize'],
        pulumi.decodeString,
      ),
      trainingBatchSize: pulumi.decodeOptionalInput(
        map['trainingBatchSize'],
        pulumi.decodeString,
      ),
      trainingCropSize: pulumi.decodeOptionalInput(
        map['trainingCropSize'],
        pulumi.decodeString,
      ),
      validationBatchSize: pulumi.decodeOptionalInput(
        map['validationBatchSize'],
        pulumi.decodeString,
      ),
      validationCropSize: pulumi.decodeOptionalInput(
        map['validationCropSize'],
        pulumi.decodeString,
      ),
      validationResizeSize: pulumi.decodeOptionalInput(
        map['validationResizeSize'],
        pulumi.decodeString,
      ),
      warmupCosineLRCycles: pulumi.decodeOptionalInput(
        map['warmupCosineLRCycles'],
        pulumi.decodeString,
      ),
      warmupCosineLRWarmupEpochs: pulumi.decodeOptionalInput(
        map['warmupCosineLRWarmupEpochs'],
        pulumi.decodeString,
      ),
      weightDecay: pulumi.decodeOptionalInput(
        map['weightDecay'],
        pulumi.decodeString,
      ),
      weightedLoss: pulumi.decodeOptionalInput(
        map['weightedLoss'],
        pulumi.decodeString,
      ),
    );
  }
}
