import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mp_portal/providers/constituency_provider.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  int _currentStep = 0;
  String? _selectedState;
  String? _selectedConstituency;

  final Map<String, List<String>> _constituenciesByState = {
    'Karnataka': ['Bengaluru South', 'Bengaluru Central', 'Bengaluru North', 'Mysuru', 'Tumakuru', 'Mandya', 'Shivamogga'],
    'Maharashtra': ['Pune', 'Mumbai South', 'Mumbai North', 'Nagpur', 'Thane'],
    'Telangana': ['Hyderabad', 'Secunderabad', 'Malkajgiri'],
    'Tamil Nadu': ['Chennai South', 'Chennai North', 'Chennai Central', 'Coimbatore'],
    'Kerala': ['Thiruvananthapuram', 'Ernakulam', 'Kozhikode'],
    'Delhi': ['New Delhi', 'South Delhi', 'East Delhi'],
    'Uttar Pradesh': ['Lucknow', 'Varanasi', 'Amethi'],
  };

  void _nextStep() {
    setState(() {
      _currentStep++;
    });
  }

  void _previousStep() {
    setState(() {
      _currentStep--;
    });
  }

  void _finishOnboarding() {
    if (_selectedState != null && _selectedConstituency != null) {
      ref.read(constituencyProvider.notifier).setConstituency(_selectedState!, _selectedConstituency!);
      context.go('/dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Center(
        child: Container(
          width: 500,
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 20,
              ),
            ],
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: _buildStepContent(theme),
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent(ThemeData theme) {
    switch (_currentStep) {
      case 0:
        return Column(
          key: const ValueKey(0),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Welcome to MP Development Intelligence Portal',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              "Let's personalize your dashboard by selecting the constituency you represent. This allows the platform to analyze development requests and generate AI recommendations specific to your constituency.",
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[700],
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _nextStep,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Continue'),
            ),
          ],
        );
      case 1:
        return Column(
          key: const ValueKey(1),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Select Your State',
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            DropdownButtonFormField<String>(
              initialValue: _selectedState,
              decoration: InputDecoration(
                labelText: 'Select State',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              items: _constituenciesByState.keys.map((state) {
                return DropdownMenuItem(value: state, child: Text(state));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedState = value;
                  _selectedConstituency = null; // reset constituency when state changes
                });
              },
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _previousStep,
                    child: const Text('Back'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _selectedState == null ? null : _nextStep,
                    child: const Text('Next'),
                  ),
                ),
              ],
            ),
          ],
        );
      case 2:
        final constituencies = _constituenciesByState[_selectedState] ?? [];
        return Column(
          key: const ValueKey(2),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Select Your Parliamentary Constituency',
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            DropdownButtonFormField<String>(
              initialValue: _selectedConstituency,
              decoration: InputDecoration(
                labelText: 'Select Constituency',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              items: constituencies.map((constituency) {
                return DropdownMenuItem(value: constituency, child: Text(constituency));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedConstituency = value;
                });
              },
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _previousStep,
                    child: const Text('Back'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _selectedConstituency == null ? null : _nextStep,
                    child: const Text('Next'),
                  ),
                ),
              ],
            ),
          ],
        );
      case 3:
        return Column(
          key: const ValueKey(3),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Onboarding Confirmation',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            _ConfirmationRow(label: 'State', value: _selectedState ?? ''),
            const SizedBox(height: 12),
            _ConfirmationRow(label: 'Parliamentary Constituency', value: _selectedConstituency ?? ''),
            const SizedBox(height: 24),
            Text(
              "Your dashboard will now display development requests, AI insights, analytics, and recommendations only for your constituency.",
              style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[700], height: 1.5),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _previousStep,
                    child: const Text('Back'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _finishOnboarding,
                    child: const Text('Go to Dashboard'),
                  ),
                ),
              ],
            ),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }
}

class _ConfirmationRow extends StatelessWidget {
  final String label;
  final String value;

  const _ConfirmationRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    );
  }
}
