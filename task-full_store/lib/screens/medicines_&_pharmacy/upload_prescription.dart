import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import '../../models/pharmacy/pharmacy_products.dart';
import '../../theme/app_theme.dart';

class UploadPrescriptionScreen extends StatefulWidget {
  final Medicine medicine;
  final void Function(String path) onUpload;

  const UploadPrescriptionScreen({
    super.key,
    required this.medicine,
    required this.onUpload,
  });

  @override
  State<UploadPrescriptionScreen> createState() =>
      _UploadPrescriptionScreenState();
}

class _UploadPrescriptionScreenState extends State<UploadPrescriptionScreen> {
  File? _pickedFile;
  bool get _uploaded => _pickedFile != null;

  Future<void> _pickFile() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 85);
    if (picked != null) setState(() => _pickedFile = File(picked.path));
  }

  @override
  Widget build(BuildContext context) {
    
    final uploadAreaBg =
        context.isDark ? const Color(0xFF1E3A5F) : const Color(0xFFF8FAFF);
    final uploadAreaBorder =
        context.isDark ? const Color(0xFF2D5A9E) : const Color(0xFFBFD0F7);
    final fileCardBg =
        context.isDark ? AppTheme.darkBg : const Color(0xFFF7F8FA);
    final fileCardBorder = context.borderColor;
    final previewBg =
        context.isDark ? const Color(0xFF0F172A) : const Color(0xFFEEF0F4);
    final fileIconBg = context.primaryLightColor;
    final verifyBg =
        context.isDark ? const Color(0xFF1E3A5F) : const Color(0xFFF0F7FF);
    final verifyBorder =
        context.isDark ? const Color(0xFF2D5A9E) : const Color(0xFFBFD0F7);

    return Scaffold(
      backgroundColor: context.cardColor,
      appBar: AppBar(
        backgroundColor: context.cardColor,
        elevation: 0,
        leading: IconButton(
          icon:
              Icon(Icons.arrow_back_ios, color: context.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Upload Prescription',
          style: TextStyle(
            color: context.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // ── Progress bar ──
          _StepProgressBar(step: 2, total: 4, label: 'Reviewing details'),

          Expanded(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Title ──
                  Text(
                    'Upload Your Prescription',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: context.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Please upload a clear photo or PDF of your doctor's\nprescription for verification.",
                    style: TextStyle(
                        fontSize: 13,
                        color: context.textSecondary,
                        height: 1.5),
                  ),
                  const SizedBox(height: 24),

                  // ── Upload area ──
                  GestureDetector(
                    onTap: _uploaded ? null : _pickFile,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 36),
                      decoration: BoxDecoration(
                        color: uploadAreaBg,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: uploadAreaBorder,
                          width: 1.5,
                        ),
                      ),
                      child: Column(children: [
                        Icon(
                          _uploaded ? Icons.check_circle_outline : Icons.cloud_upload_outlined,
                          size: 40,
                          color: _uploaded ? Colors.green : const Color(0xFF1565C0),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _uploaded ? 'File Uploaded!' : 'Tap to upload or drag and drop',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: _uploaded ? Colors.green : context.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Supports JPG, PNG, or PDF (Max 10MB)',
                          style: TextStyle(fontSize: 12, color: context.textSecondary),
                        ),
                      ]),
                    ),
                  ),

                  // ── Review Submitted File ──
                  if (_uploaded) ...[
                    const SizedBox(height: 28),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Review Submitted File',
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: context.textPrimary),
                        ),
                        TextButton.icon(
                          onPressed: () =>
                              setState(() => _pickedFile = null),
                          icon: const Icon(Icons.edit_outlined,
                              size: 14, color: Color(0xFF1565C0)),
                          label: const Text('Change',
                              style: TextStyle(
                                  fontSize: 13, color: Color(0xFF1565C0))),
                          style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              tapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // File preview card
                    Container(
                      decoration: BoxDecoration(
                        color: fileCardBg,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: fileCardBorder),
                      ),
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12)),
                            child: _pickedFile != null
    ? Image.file(_pickedFile!, height: 160, width: double.infinity, fit: BoxFit.cover)
    : Container(height: 100, color: previewBg, child: Icon(Icons.description_outlined, size: 48, color: context.textSecondary)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: fileIconBg,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(Icons.insert_drive_file,
                                    color: Color(0xFF1565C0), size: 20),
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _pickedFile!.path.split('/').last,
                                    style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: context.textPrimary),
                                  ),
                                  Text(
                                    'UPLOADED 2 MINS AGO',
                                    style: TextStyle(
                                        fontSize: 10,
                                        color: context.textSecondary,
                                        letterSpacing: 0.4),
                                  ),
                                ],
                              ),
                            ]),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // ── Verification status ──
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: verifyBg,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: verifyBorder),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.verified_user_outlined,
                              color: Color(0xFF1565C0), size: 22),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Verification Pending',
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF1565C0)),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Our licensed pharmacist is currently reviewing your document. This typically takes 15–30 minutes.',
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: context.textSecondary,
                                      height: 1.5),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ── Steps ──
                    _StatusStep(
                      icon: Icons.check_circle,
                      iconColor: Colors.green,
                      label: 'Document Uploaded',
                      done: true,
                    ),
                    const SizedBox(height: 14),
                    _StatusStep(
                      icon: Icons.radio_button_checked,
                      iconColor: const Color(0xFF1565C0),
                      label: 'Pharmacist Reviewing',
                      done: false,
                      active: true,
                    ),
                    const SizedBox(height: 14),
                    _StatusStep(
                      icon: Icons.radio_button_unchecked,
                      iconColor: Colors.grey,
                      label: 'Order Ready',
                      done: false,
                    ),

                    const SizedBox(height: 20),

                    // HIPAA note
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.lock_outline,
                            size: 12, color: context.textSecondary),
                        const SizedBox(width: 4),
                        Text(
                          'Your medical information is encrypted and handled\nsecurely according to HIPAA standards.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 11,
                              color: context.textSecondary,
                              height: 1.5),
                        ),
                      ],
                    ),
                  ],

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // ── Continue to Checkout button ──
          Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            decoration: BoxDecoration(
              color: context.cardColor,
              boxShadow: [
                BoxShadow(
                    color: context.textPrimary.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -3))
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _uploaded
                    ? () {
                        widget.onUpload(_pickedFile!.path);
                        Navigator.pop(context);
                      }
                    : null,
                icon: const SizedBox.shrink(),
                label: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text('Continue to Checkout',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, size: 18),
                  ],
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                  disabledBackgroundColor: context.isDark
                      ? AppTheme.darkBorder
                      : Colors.grey[300],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Step Progress Bar ────────────────────────────────────────────────────────

class _StepProgressBar extends StatelessWidget {
  final int step;
  final int total;
  final String label;

  const _StepProgressBar(
      {required this.step, required this.total, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.cardColor,
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Step $step of $total',
                style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1565C0)),
              ),
              Text(
                label,
                style: TextStyle(fontSize: 12, color: context.textSecondary),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: step / total,
              minHeight: 5,
              backgroundColor: context.borderColor,
              valueColor:
                  const AlwaysStoppedAnimation(Color(0xFF1565C0)),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Status Step ──────────────────────────────────────────────────────────────

class _StatusStep extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final bool done;
  final bool active;

  const _StatusStep({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.done,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 22),
        const SizedBox(width: 12),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight:
                active || done ? FontWeight.w600 : FontWeight.normal,
            color: done
                ? Colors.green
                : active
                    ? const Color(0xFF1565C0)
                    : context.textSecondary,
          ),
        ),
      ],
    );
  }
}