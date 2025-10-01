import 'package:flutter/material.dart';
import 'package:latihan2_11pplg2/components/custom_button.dart';
import 'package:latihan2_11pplg2/components/custom_textfield.dart';
import 'package:latihan2_11pplg2/components/custom_card.dart';
import 'package:latihan2_11pplg2/controller/contact_controller.dart';
import 'package:get/get.dart';

class ContactPage extends StatelessWidget {
  ContactPage({ super.key });
  final ContactController contactController = Get.find<ContactController>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Manager'),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: contactController.nameController,
                        label: 'Add new contact',
                      ),
                    ),
                    CustomButton(
                      myText: 'Add',
                      onPressed: () {
                        contactController.addName();
                      },
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Expanded(
                  child: Obx(() => ListView.builder(
                    itemCount: contactController.names.length,
                    itemBuilder: (context, index) {
                      final contact = contactController.names[index];
                      
                      return Card(
                        child: ListTile(
                          title: Text(contact['name']),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(Icons.edit, color: Colors.blue),
                                onPressed: () {
                                  contactController.editName(index);
                                },
                              ),
                              IconButton(
                                icon: Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  contactController.deleteName(index);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  )),
                ),
              ],
            ),
          ),
          // Edit Overlay
          Obx(() => contactController.showEditOverlay.value
              ? CustomEditOverlay(
                  controller: contactController.editNameController,
                  title: 'Edit Contact',
                  onSave: () {
                    contactController.saveEditOverlay();
                  },
                  onCancel: () {
                    contactController.cancelEditOverlay();
                  },
                )
              : SizedBox.shrink()),
        ],
      ),
    );
  }
}