import 'package:flutter/material.dart';

class AppBarUtil extends StatelessWidget implements PreferredSizeWidget {
  const AppBarUtil({
    super.key,
    this.isIcon = true,
    this.backgroundColor,
    this.onTap,
    this.customIcon,
    this.iconData,
    this.iconColor,
    this.heightAppBar = kToolbarHeight,
    this.centerTitle,
    this.title,
    this.leading,
    this.actions,
    this.titleSpacing,
    this.actionPaddingH,
    this.actionPaddingV,
    this.bottom,
    this.leadingWidth,
  });

  final Widget? leading;
  final Widget? title;
  final bool? centerTitle;
  final Color? backgroundColor;
  final double heightAppBar;
  final VoidCallback? onTap;
  final List<Widget>? actions;
  final double? titleSpacing;
  final double? actionPaddingH;
  final double? actionPaddingV;
  final PreferredSizeWidget? bottom;

  final Widget? customIcon;
  final bool? isIcon;
  final IconData? iconData;
  final Color? iconColor;
  final double? leadingWidth;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      
      title: title,
      titleSpacing: titleSpacing,
      centerTitle: centerTitle,
      surfaceTintColor: Colors.transparent,
      toolbarHeight: heightAppBar,
      backgroundColor: backgroundColor ?? Theme.of(context).colorScheme.surface,
      leading: leading, 
      // ?? BackButtonUtil(onTap: onTap, iconColor: iconColor),
      actions: actions,
      leadingWidth: leadingWidth,
      actionsPadding: EdgeInsets.symmetric(
        horizontal: actionPaddingH ?? 0,
        vertical: actionPaddingV ?? 0,
      ),
      bottom: bottom,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(heightAppBar);
}

class BackButtonUtil extends StatelessWidget {
  const BackButtonUtil({
    super.key,
    this.onTap,
    this.isNotIconWidget,
    this.iconData,
    this.iconColor,
    this.customIcon,
    this.iconSize,
    this.isOnSurface,
  });

  final VoidCallback? onTap;
  final bool? isNotIconWidget;
  final IconData? iconData;
  final Color? iconColor;
  final double? iconSize;
  final Widget? customIcon;
  final bool? isOnSurface;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: isNotIconWidget ?? false
          ? customIcon!
          : Icon(
              iconData ?? Icons.arrow_back_rounded,
              size: iconSize,
              color:
                  iconColor ??
                  ((isOnSurface ?? false)
                      ? Theme.of(context).colorScheme.onSurface
                      : Theme.of(context).colorScheme.onInverseSurface),
            ),
    );
  }
}

class AppBarBackUtil extends StatelessWidget implements PreferredSizeWidget {
  const AppBarBackUtil({
    super.key,
    this.isIcon = true,
    this.backgroundColor,
    this.onTap,
    this.customIcon,
    this.iconData,
    this.iconColor,
    this.heightAppBar = kToolbarHeight,
    this.centerTitle,
    this.title,
    this.enableleading,
  });

  final bool? isIcon;
  final Color? backgroundColor;
  final VoidCallback? onTap;
  final IconData? iconData;
  final Color? iconColor;
  final Widget? customIcon;
  final double heightAppBar;
  final bool? centerTitle;
  final Widget? title;
  final bool? enableleading;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: title,
      centerTitle: centerTitle,
      toolbarHeight: heightAppBar,
      backgroundColor:
          backgroundColor ?? Theme.of(context).colorScheme.inverseSurface,
      leading: (enableleading ?? true)
          ? IconButton(
              onPressed: onTap,
              icon: isIcon ?? false
                  ? Icon(
                      iconData ?? Icons.arrow_back_rounded,
                      color:
                          iconColor ??
                          Theme.of(context).colorScheme.onInverseSurface,
                    )
                  : customIcon!,
            )
          : const SizedBox.shrink(),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(heightAppBar);
}
