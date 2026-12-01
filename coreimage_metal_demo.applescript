use AppleScript version "2.4"
use scripting additions
use framework "Foundation"
use framework "AppKit"
use framework "CoreImage"

property runArguments : missing value

on run
    try
        set runArguments to {libraryPath:(POSIX path of (path to desktop as text)) & "PatternGallery.metallib"}
        if my NSThread's isMainThread() as boolean then
            my performDemo:runArguments
        else
            my performSelectorOnMainThread:"performDemo:" withObject:runArguments waitUntilDone:true
        end if
    on error errorMessage number errorNumber
        return "Error: " & errorNumber & ". " & errorMessage
    end try
end run

on applicationShouldTerminateAfterLastWindowClosed:sender
    return true
end applicationShouldTerminateAfterLastWindowClosed:

on performDemo:runArguments
    if (current application's NSThread's isMainThread()) is false then error "Run this script on the main thread."

    set theKernel to createKernel(runArguments's libraryPath)
    set imageWidth to 900
    set imageHeight to 900
    set outputImage to createExtent(theKernel, imageWidth, imageHeight)
    if outputImage is missing value then error "Core Image couldn't apply the Metal kernel."

    set imageRep to current application's NSCIImageRep's imageRepWithCIImage:outputImage
    if imageRep is missing value then error "AppKit couldn't create an image representation from Core Image."

    set theImage to current application's NSImage's alloc()'s initWithSize:(current application's NSMakeSize(imageWidth, imageHeight))
    theImage's addRepresentation:imageRep

    set theApp to current application's NSApplication's sharedApplication()
    theApp's setActivationPolicy:(current application's NSApplicationActivationPolicyRegular)
    theApp's setDelegate:me

    set theWindow to createWindow("25 Procedural Core Image MSL Patterns", imageWidth, imageHeight)
    set theImageView to createImageView(theImage, imageWidth, imageHeight)
    theWindow's setContentView:theImageView
    theWindow's performSelector:(current application's NSSelectorFromString("center"))
    theWindow's makeKeyAndOrderFront:(missing value)
    theApp's performSelector:(current application's NSSelectorFromString("run"))
end performDemo:

on createKernel(libraryPath)
    set libraryURL to current application's NSURL's fileURLWithPath:libraryPath
    set libraryData to current application's NSData's dataWithContentsOfURL:libraryURL
    if libraryData is missing value then error "Couldn't read PatternGallery.metallib at " & libraryPath

    set theKernel to current application's CIKernel's kernelWithFunctionName_fromMetalLibraryData_error_("patternGallery", libraryData, missing value)
    if theKernel is missing value then error "Core Image couldn't load the patternGallery function from PatternGallery.metallib."
    return theKernel
end createKernel

on createExtent(theKernel, width, height)
    set imageRect to current application's NSMakeRect(0, 0, width, height)
    return theKernel's applyWithExtent:imageRect arguments:{}
end createExtent

on createImageView(theImage, width, height)
    set viewFrame to current application's NSMakeRect(0, 0, width, height)
    set imageView to current application's NSImageView's alloc()'s initWithFrame:viewFrame
    imageView's setImage:theImage
    imageView's setImageScaling:(current application's NSImageScaleProportionallyUpOrDown)
    return imageView
end createImageView

on createWindow(theTitle, width, height)
    set windowRect to current application's NSMakeRect(0, 0, width, height)
    set styleMask to 11
    set theWindow to current application's NSWindow's alloc()'s initWithContentRect:windowRect styleMask:styleMask backing:(current application's NSBackingStoreBuffered) defer:false
    theWindow's setTitle:theTitle
    return theWindow
end createWindow
