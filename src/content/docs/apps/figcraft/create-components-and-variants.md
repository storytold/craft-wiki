---
title: Create components and variants
description: Turn a layer into a component, combine components into a set of variants, add component properties, and place, change, reset and detach instances.
sidebar:
  order: 12
type: guide
category: Design systems
summary: Make a button once, give it variants and reuse it as instances.
cover: https://media.craft.wiki/figcraft/guide-component-variants-5f3a5aa3f968.webp
parent: workflows
---

A component is a layer you design once and reuse. Each copy is an instance: it follows the main component, and keeps the changes you make to it. This guide shows how to make a component, group several components as variants, add properties, and work with instances. The **Design system starter** template on the home screen has a **Button** and an **Input** component set to try this on.

## Make a component

1. Select a layer, usually a frame with auto layout.
2. Press **Ctrl+Alt+K** (**⌥⌘K** on a Mac), choose **Object › Create component**, or click **Create component** in the top row of the Design panel.

The layer becomes a main component. Its name and its row in the Layers panel turn purple.

To make a separate component from each of several selected layers, choose **Object › Create multiple components**.

The Design panel of a component has a **Description** and a **Documentation link** field. Use them to say how and when to use the component.

## Combine components as variants

Variants are components that belong together, such as the default, hover and disabled states of one button. They share one name in the Assets panel, and an instance switches between them with a menu.

1. Make a component for each state.
2. Select all of them and choose **Object › Combine as variants**.

FigCraft puts them in a component set, drawn with a dashed purple outline. Each variant is named after its property values, for example `Type=Primary, State=Hover`.

![The Components page of the Design system starter template with the Button component set selected: nine button variants in a dashed purple outline. The Design panel shows the Properties section with the variant properties Type (Primary, Secondary, Ghost) and State (Default, Hover, Disabled), a Label text property, and an Add variant button](https://media.craft.wiki/figcraft/guide-component-variants-5f3a5aa3f968.webp)

Select the component set to manage its variants in the **Properties** section:

- **Add variant** adds a variant with a new value and selects it, so you can design it.
- The button with two sliders on a property row (**Edit property**) opens the property's **Name**, its **Default value** and its **Values**. The default is the top left variant in the set. **Add variant with a new value** is here too.
- **−** on a row deletes the property.
- **Resize to fit** resizes the set to fit its variants.

When you select one variant, the panel shows **Current variant**, with a menu for each property. Choose a value there to change which combination the variant stands for. Every variant needs its own combination: if two have the same values, FigCraft says so and offers **Select conflicting variants**.

## Add component properties

Properties let an instance change part of a component without overrides by hand. Select the component or the component set and click **+** in the **Properties** header.

| Property | What an instance can change |
| --- | --- |
| **Boolean** | Shows or hides a layer, such as an icon. |
| **Variant** | Chooses between variants. Adding one to a single component makes it a component set. |
| **Text** | The words of a text layer, such as a button's label. |
| **Instance swap** | Which component a nested instance uses, such as the icon in a button. |

To connect a property to a layer, select the layer inside the component. The **Component property** section of the Design panel lists what the layer can be bound to, for example **Visibility** for any layer and **Instance** for a nested instance. Open the menu next to it, which reads **Not bound**, and choose a property, or **Create property…** to make one.

## Place and change instances

1. Click **Assets** in the left rail, or press **Alt+2**. **Local components** lists the components of the file, and **Search assets** filters them.
2. Drag a component onto the canvas.

Select the instance. The **Instance** section of the Design panel shows the component's name and its properties.

![The Card component's nested Button instance is selected. The Design panel shows the Instance section with the component menu set to Button, an Expose properties to instances checkbox, the Type menu set to Primary, the State menu set to Default and the Label field set to Open, then a Component property section with Visibility and Instance both Not bound](https://media.craft.wiki/figcraft/guide-component-instance-d07f2c1f4cc0.webp)

- Choose another value in a variant menu, such as **State**, to switch the variant.
- Type in a text property, such as **Label**, to change the words.
- Open the menu with the component's name to swap the instance for another component.
- Change the instance's fill, text or other properties directly. These changes are overrides: they stay when the main component changes.

For an instance nested in another component, **Expose properties to instances** shows its properties on instances of the outer component as well.

## Reset, detach and update

The buttons in the **Instance** header, and the **…** menu next to them, act on the selected instance. The same commands are in the **Object** menu.

| Command | What it does |
| --- | --- |
| **Go to main component** (**Ctrl+Alt+Shift+K**) | Selects the main component and shows it. |
| **Reset all changes** | Removes the instance's overrides. |
| **Push changes to main component** | Copies the instance's changes into the main component, so every instance gets them. |
| **Detach instance** (**Ctrl+Alt+B**) | Turns the instance into ordinary layers that no longer follow the component. |

If a main component was deleted, select one of its instances and choose **Object › Restore main component** to bring it back.

## Related

- [Workflows](/apps/figcraft/workflows/): slots, libraries and publishing components.
- [Build a layout with auto layout](/apps/figcraft/build-a-layout-with-auto-layout/)
- [Use styles and variables](/apps/figcraft/use-styles-and-variables/)
- [Link screens into a prototype](/apps/figcraft/link-screens-into-a-prototype/)
