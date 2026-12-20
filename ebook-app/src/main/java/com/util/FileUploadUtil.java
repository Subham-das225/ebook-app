
package com.util;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;

import jakarta.servlet.ServletContext;
import jakarta.servlet.http.Part;

/**
 * Saves an uploaded book cover into the webapp's "book" folder.
 */
public final class FileUploadUtil {

    private FileUploadUtil() {
    }

    /**
     * @return the stored file name, or null if nothing was uploaded.
     */
    public static String saveBookImage(Part part, ServletContext ctx)
            throws IOException {

        if (part == null || part.getSize() == 0) {
            return null;
        }

        // Get uploaded file name
        String submitted = part.getSubmittedFileName();

        if (submitted == null || submitted.trim().isEmpty()) {
            return null;
        }

        submitted = Paths.get(submitted).getFileName().toString();

        // Generate a unique and safe file name
        String safe = System.currentTimeMillis() + "_"
                + submitted.replaceAll("[^a-zA-Z0-9._-]", "_");

        // Create book folder
        String realPath = ctx.getRealPath("");

        if (realPath == null) {
            throw new IOException("Web application path is unavailable");
        }

        File dir = new File(realPath, "book");

        if (!dir.exists()) {
            dir.mkdirs();
        }

        // Save uploaded image
        Files.copy(
                part.getInputStream(),
                new File(dir, safe).toPath(),
                StandardCopyOption.REPLACE_EXISTING
        );

        return safe;
    }
}
