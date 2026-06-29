import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/Models/UserModel.dart';
import '../../../core/Service/Firebase_Store/FireStoreForUsers.dart';
import '../../core/Utilities/Styles.dart';
import '../../core/Utilities/TextStyles.dart';
import '../Drawer.dart';
import 'UserRepo.dart';
import 'ViewModel/users_cubit.dart';


// Main View Widget
class UserView extends StatelessWidget {
  const UserView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserCubit(UserRepo()),
      child: Scaffold(
        backgroundColor: AppColors.lightBackground,
        appBar: AppBar(
          title: Text(
            'Users',
            style: AppTextStyles.heading(AppColors.lightText),
          ),
          backgroundColor: AppColors.lightCard,
          elevation: 1,
          centerTitle: true,
          leading: Builder(
            builder: (context) => IconButton(
              icon: Icon(Icons.menu, color: AppColors.primaryNavy),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.refresh, color: AppColors.primaryNavy),
              onPressed: () => context.read<UserCubit>().refreshUsers(), // Call your existing function
            ),
          ],
        ),
        // Center the list and constrain its width for larger screens
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800), // Max width for tablet/desktop
            child: const UserList(),
          ),
        ),
        drawer: const AdminDrawer(),
      ),
    );
  }
}

// Widget to display the list of users from the stream.
class UserList extends StatelessWidget {
  const UserList({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<UserModel>>(
      stream: context.read<UserCubit>().streamUsers(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: AppColors.accentyellow));
        }
        if (snapshot.hasError) {
          return Center(child: Text('An error occurred: ${snapshot.error}', style: AppTextStyles.body(AppColors.lightSecondaryText)));
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text('No users found.', style: AppTextStyles.body(AppColors.lightSecondaryText)));
        }

        final users = snapshot.data!;

        return ListView.builder(
          itemCount: users.length,
          itemBuilder: (context, index) {
            final user = users[index];
            return Card(
              color: AppColors.lightCard,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              shadowColor: AppColors.lightBackground.withOpacity(0.5),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                title: Text(
                  '${user.firstName} ${user.lastName}',
                  style: AppTextStyles.subheading(AppColors.lightText),
                ),
                subtitle: Text(
                  user.email,
                  style: AppTextStyles.body(AppColors.lightSecondaryText),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: AppColors.accentyellow),
                      onPressed: () => _showUserDialog(context, user: user),
                    ),
                    IconButton(
                      icon: Icon(Icons.delete, color: Colors.red.shade400),
                      onPressed: () => _showDeleteConfirmation(context, user.uid),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

/// Helper function to show a confirmation dialog before deleting a user.
Future<void> _showDeleteConfirmation(BuildContext context, String userId) {
  return showDialog(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        backgroundColor: AppColors.lightCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text('Delete User', style: AppTextStyles.heading(AppColors.lightText)),
        content: Text('Are you sure you want to delete this user?', style: AppTextStyles.body(AppColors.lightSecondaryText)),
        actions: [
          TextButton(
            child: Text('Cancel', style: AppTextStyles.button(AppColors.lightSecondaryText)),
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
          TextButton(
            child: Text('Delete', style: AppTextStyles.button(Colors.red.shade400)),
            onPressed: () {
              context.read<UserCubit>().deleteUser(userId);
              Navigator.of(dialogContext).pop();
            },
          ),
        ],
      );
    },
  );
}

/// Helper function to show a dialog for adding or editing a user.
Future<void> _showUserDialog(BuildContext context, {UserModel? user}) {
  final isEditing = user != null;
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController(text: user?.email);
  final firstNameController = TextEditingController(text: user?.firstName);
  final lastNameController = TextEditingController(text: user?.lastName);
  final phoneController = TextEditingController(text: user?.phoneNumber.toString() == '0' ? '' : user?.phoneNumber.toString());

  // Helper for input decoration
  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: AppTextStyles.caption(AppColors.lightSecondaryText),
      enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.lightSecondaryText.withOpacity(0.5))),
      focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primaryNavy)),
    );
  }

  return showDialog(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        backgroundColor: AppColors.lightCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text(isEditing ? 'Edit User' : 'Add User', style: AppTextStyles.heading(AppColors.lightText)),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(controller: firstNameController, style: AppTextStyles.body(AppColors.lightText), decoration: _inputDecoration('First Name')),
                const SizedBox(height: 8),
                TextFormField(controller: lastNameController, style: AppTextStyles.body(AppColors.lightText), decoration: _inputDecoration('Last Name')),
                const SizedBox(height: 8),
                TextFormField(controller: emailController, style: AppTextStyles.body(AppColors.lightText), decoration: _inputDecoration('Email'), keyboardType: TextInputType.emailAddress),
                const SizedBox(height: 8),
                TextFormField(controller: phoneController, style: AppTextStyles.body(AppColors.lightText), decoration: _inputDecoration('Phone Number'), keyboardType: TextInputType.phone),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            child: Text('Cancel', style: AppTextStyles.button(AppColors.lightSecondaryText)),
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentyellow,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text('Save', style: AppTextStyles.button(AppColors.lightCard)),
            onPressed: () {
              final newUser = UserModel(
                uid: user?.uid ?? FirebaseFirestore.instance.collection('users').doc().id,
                email: emailController.text,
                firstName: firstNameController.text,
                lastName: lastNameController.text,
                phoneNumber: int.tryParse(phoneController.text) ?? 0,
                createdAt: user?.createdAt ?? DateTime.now(),
              );

              if (isEditing) {
                context.read<UserCubit>().updateUser(newUser);
              } else {
                context.read<UserCubit>().addUser(newUser);
              }

              Navigator.of(dialogContext).pop();
            },
          ),
        ],
      );
    },
  );
}

