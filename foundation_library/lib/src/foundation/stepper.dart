/// Multi-step setup UI components
import 'package:foundation_library/foundation_library.dart';

class SetupStepButton {
  final String text;
  final IconData icon;
  final VoidCallback onPressed;

  SetupStepButton({
    required this.text,
    required this.icon,
    required this.onPressed,
  });
}

class SetupStepData {
  final String stepNumber;
  final String title;
  final String description;
  final String buttonText;
  final IconData? buttonIcon;
  final String? timeEstimate;
  final bool isCompleted;
  final bool isActive;
  final bool isError;
  final VoidCallback? onButtonPressed;
  final String? completedText;
  final IconData? completedIcon;
  final String? incompleteText;
  final IconData? incompleteIcon;
  final List<SetupStepButton>? customButtons;

  const SetupStepData({
    required this.stepNumber,
    required this.title,
    required this.description,
    required this.buttonText,
    this.buttonIcon,
    this.timeEstimate,
    this.isCompleted = false,
    this.isActive = false,
    this.isError = false,
    this.onButtonPressed,
    this.completedText,
    this.completedIcon,
    this.incompleteText,
    this.incompleteIcon,
    this.customButtons,
  });

  SetupStepData copyWith({
    String? stepNumber,
    String? title,
    String? description,
    String? buttonText,
    IconData? buttonIcon,
    String? timeEstimate,
    bool? isCompleted,
    bool? isActive,
    bool? isError,
    VoidCallback? onButtonPressed,
    String? borderImagePath,
    String? completedText,
    IconData? completedIcon,
    String? incompleteText,
    IconData? incompleteIcon,
    List<SetupStepButton>? customButtons,
  }) {
    return SetupStepData(
      stepNumber: stepNumber ?? this.stepNumber,
      title: title ?? this.title,
      description: description ?? this.description,
      buttonText: buttonText ?? this.buttonText,
      buttonIcon: buttonIcon ?? this.buttonIcon,
      timeEstimate: timeEstimate ?? this.timeEstimate,
      isCompleted: isCompleted ?? this.isCompleted,
      isActive: isActive ?? this.isActive,
      isError: isError ?? this.isError,
      onButtonPressed: onButtonPressed ?? this.onButtonPressed,
      completedText: completedText ?? this.completedText,
      completedIcon: completedIcon ?? this.completedIcon,
      incompleteText: incompleteText ?? this.incompleteText,
      incompleteIcon: incompleteIcon ?? this.incompleteIcon,
      customButtons: customButtons ?? this.customButtons,
    );
  }
}

class MultiStepSetupWidget extends StatelessWidget {
  final List<SetupStepData> steps;

  const MultiStepSetupWidget({
    super.key,
    required this.steps,
  }) : assert(steps.length > 0, 'Steps list cannot be empty');

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...steps.asMap().entries.map((entry) {
            final stepData = entry.value;

            return _StepCard(
              stepData: entry.value,
            ).marginOnly(
              top: stepData.isActive ? 30 : 0,
              bottom: 16,
            );
          }),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  final SetupStepData stepData;

  const _StepCard({
    required this.stepData,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final isCompleted = stepData.isCompleted;
    final isActive = stepData.isActive;
    final isError = stepData.isError;

    // Border color logic
    Color borderColor;
    if (isError) {
      borderColor = Colors.transparent; // No border for error state
    } else if (isCompleted) {
      borderColor = Colors.transparent; // No border for completed state
    } else if (isActive) {
      borderColor = colorScheme.primary; // Blue border for active
    } else {
      borderColor = theme.disabledColor; // Grey border for inactive
    }

    // Step number color logic
    Color stepNumberColor;
    if (isCompleted) {
      stepNumberColor = theme.disabledColor; // Disabled grey
    } else if (isActive) {
      stepNumberColor = colorScheme.primary; // Primary blue for active
    } else {
      stepNumberColor = theme.disabledColor; // Grey for inactive/incomplete
    }

    // Background color logic
    Color backgroundColor;
    if (isError) {
      backgroundColor =
          theme.colorScheme.errorContainer; // Warning color for error
    } else if (isCompleted) {
      backgroundColor =
          theme.colorScheme.onTertiary; // Success color for completed
    } else {
      backgroundColor = colorScheme.surface; // Whit
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        CustomPaint(
          painter: borderColor != Colors.transparent
              ? DottedBorderPainter(
                  color: borderColor,
                  strokeWidth: 3,
                  gap: 3,
                  dashWidth: 5,
                )
              : null,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 30),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      stepData.stepNumber,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: stepNumberColor,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    if (isCompleted) ...[
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.tertiary,
                          borderRadius: BorderRadius.circular(32),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              stepData.completedIcon ?? Icons.check,
                              size: 14,
                              color: colorScheme.onSurface,
                            ),
                            Text(
                              stepData.completedText ??
                                  'dashboard_step_complete_status'.tr,
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: colorScheme.onSurface,
                              ),
                            ).marginOnly(left: 4),
                          ],
                        ),
                      ),
                    ],
                    if (isError) ...[
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.onErrorContainer,
                          borderRadius: BorderRadius.circular(32),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              stepData.incompleteIcon ?? Icons.block_outlined,
                              size: 14,
                              color: colorScheme.onSurface,
                            ),
                            Text(
                              stepData.incompleteText ??
                                  'dashboard_step_incomplete_status'.tr,
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: colorScheme.onSurface,
                              ),
                            ).marginOnly(left: 4),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
                Text(
                  stepData.title,
                  style: theme.textTheme.headlineMedium,
                ).marginSymmetric(vertical: 8),
                Text(
                  stepData.description,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(fontWeight: FontWeight.w400),
                ),
                if (stepData.customButtons != null &&
                    stepData.customButtons!.isNotEmpty) ...[
                  ...stepData.customButtons!.asMap().entries.map((entry) {
                    final index = entry.key;
                    final button = entry.value;

                    if (index == 0) {
                      return PositiveButton(
                        text: button.text,
                        onPressed: button.onPressed,
                        icon: button.icon,
                        customTextColor: theme.colorScheme.onSurface,
                        size: ButtonSize.large,
                        fullWidth: true,
                      ).marginOnly(top: 16);
                    } else {
                      return ActiveButton(
                        text: button.text,
                        icon: button.icon,
                        size: ButtonSize.large,
                        onPressed: button.onPressed,
                        fullWidth: true,
                      ).marginOnly(top: 12);
                    }
                  }).toList(),
                ] else if (isActive || isError) ...[
                  ActiveButton(
                    text: stepData.buttonText,
                    icon: stepData.buttonIcon,
                    size: ButtonSize.large,
                    onPressed: stepData.onButtonPressed ?? () {},
                    fullWidth: true,
                  ).marginOnly(top: 24),
                ],
                if (stepData.timeEstimate != null && !isCompleted) ...[
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: theme.disabledColor,
                      ),
                      Flexible(
                        child: Text(
                          stepData.timeEstimate!,
                          style: theme.textTheme.labelLarge?.copyWith(
                            fontStyle: FontStyle.italic,
                          ),
                        ).marginOnly(left: 6),
                      ),
                    ],
                  ).marginOnly(top: 12),
                ],
              ],
            ),
          ),
        ),

        // Image only appears when step is active
        if (isActive)
          Positioned(
            top: -40,
            right: 20,
            child: Image.asset(
              'packages/foundation_library/assets/images/characters.png',
              height: 80,
              width: 120,
              fit: BoxFit.contain,
            ),
          ),
      ],
    );
  }
}
