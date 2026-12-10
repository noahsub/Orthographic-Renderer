using System;
using System.IO;
using System.Linq;
using Avalonia.Controls;
using Orthographic.Renderer.Interfaces;
using Orthographic.Renderer.Managers;
using Orthographic.Renderer.Windows;

namespace Orthographic.Renderer.Pages;

public partial class RequirementsPage : UserControl, IPage
{
    public string NavigationName { get; } = "RequirementsPage";

    public RequirementsPage()
    {
        Initialize();
    }

    public void Initialize()
    {
        InitializeComponent();
    }

    public void OnFirstLoad() { }

    public void OnNavigatedTo()
    {
        if (!string.IsNullOrEmpty(DataManager.BlenderPath))
        {
            var mainWindow = (MainWindow)this.VisualRoot!;
            NavigationManager.SwitchPage(mainWindow, "HardwarePage");
            return;
        }

        InstructionsTextBlock.Text = "Blender must be installed. If it is already installed please add it to your system path.";
    }
}