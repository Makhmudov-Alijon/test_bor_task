import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test_bor_task/core/router/routes.dart';
import 'package:test_bor_task/features/auth/presentation/bloc/profile_bloc/profile_bloc.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state.loggedOut && context.mounted) {
            context.go(RouterPath.phoneNumber);
          }
        },
        builder: (context, state) {
          if (state.isLoading && state.profileData == null) {
            return Center(child: CircularProgressIndicator());
          }
          if (state.errorMessage != null && state.profileData == null) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      state.errorMessage!,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    SizedBox(height: 16),
                    TextButton(
                      onPressed: () => context.read<ProfileBloc>().add(
                            ProfileEvent.getProfileData(),
                          ),
                      child: Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }
          final profile = state.profileData;
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (state.isLoading)
                    Padding(
                      padding: EdgeInsets.only(bottom: 16),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  if (profile != null) ...[
                    _ProfileTile(
                      label: 'ID',
                      value: profile.id?.toString() ?? '—',
                    ),
                    _ProfileTile(
                      label: 'Username',
                      value: profile.username ?? '—',
                    ),
                    _ProfileTile(
                      label: 'Phone',
                      value: profile.phone ?? '—',
                    ),
                    _ProfileTile(
                      label: 'Language',
                      value: profile.language ?? '—',
                    ),
                  ],
                  Spacer(),
                  OutlinedButton(
                    onPressed: () {
                      context.read<ProfileBloc>().add(ProfileEvent.logOut());
                    },
                    child: Text('Log out'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}
