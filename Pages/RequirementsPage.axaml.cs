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
        if (BlenderExists())
        {
            var mainWindow = (MainWindow)this.VisualRoot!;
            NavigationManager.SwitchPage(mainWindow, "HardwarePage");
            return;
        }

        InstructionsTextBlock.Text = "Please add 'blender' to your system path";
    }

    public static bool BlenderExists(string blenderPath = "")
    {
        if (!String.IsNullOrEmpty(blenderPath))
        {
            return File.Exists(blenderPath);
        }

        else
        {
            var path = Environment.GetEnvironmentVariable("PATH");
            if (path == null)
            {
                return false;
            }

            return path
                .Split(Path.PathSeparator)
                .Any(dir =>
                    File.Exists(Path.Combine(dir, "blender")) ||
                    File.Exists(Path.Combine(dir, "blender.exe"))
                );
        }
    }
}