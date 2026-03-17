import 'package:flutter/material.dart';

class HoldToBuyButton extends StatefulWidget {
  final VoidCallback onSuccess;

  const HoldToBuyButton({
    super.key,
    required this.onSuccess,
  });

  @override
  State<HoldToBuyButton> createState() => _HoldToBuyButtonState();
}

class _HoldToBuyButtonState extends State<HoldToBuyButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  bool isLoading = false;
  bool isSuccess = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _controller.addStatusListener((status) async {
      if (status == AnimationStatus.completed) {
        setState(() => isLoading = true);

        await Future.delayed(const Duration(milliseconds: 800));

        if (!mounted) return;

        setState(() {
          isLoading = false;
          isSuccess = true;
        });

        /// 🔒 PRICE LOCK CALLBACK
        widget.onSuccess();
      }
    });
  }

  void _startHolding() {
    if (isSuccess) return; // prevent re-trigger
    _controller.forward();
  }

  void _cancelHolding() {
    if (_controller.value < 1) {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _startHolding(),
      onTapUp: (_) => _cancelHolding(),
      onTapCancel: _cancelHolding,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            alignment: Alignment.center,
            children: [
              /// 🔵 Progress Ring
              SizedBox(
                height: 90,
                width: 90,
                child: CircularProgressIndicator(
                  value: _controller.value,
                  strokeWidth: 6,
                  color: Colors.green,
                ),
              ),

              /// ⚫ Button
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                decoration: BoxDecoration(
                  color: isSuccess ? Colors.green : Colors.black,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: _buildContent(),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildContent() {
    if (isLoading) {
      return const SizedBox(
        height: 18,
        width: 18,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: Colors.white,
        ),
      );
    }

    if (isSuccess) {
      return const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check, color: Colors.white, size: 18),
          SizedBox(width: 6),
          Text(
            "Bought",
            style: TextStyle(color: Colors.white),
          ),
        ],
      );
    }

    return const Text(
      "Hold to Buy",
      style: TextStyle(color: Colors.white),
    );
  }
}