class MediaUploader < CarrierWave::Uploader::Base
  # Include RMagick or MiniMagick support:
  # include CarrierWave::RMagick
  include CarrierWave::MiniMagick

  # Choose what kind of storage to use for this uploader:
  storage :file
  # storage :fog

  # Override the directory where uploaded files will be stored.
  # This is a sensible default for uploaders that are meant to be mounted:
  def store_dir
    "system/#{model.class.to_s.underscore}/#{mounted_as}/#{model.id}"
  end

  # Provide a default URL as a default if there hasn't been a file uploaded:
  def default_url
    "/assets/no-image.jpg"
  end

  # Process files as they are uploaded:
  process resize_to_fit: [ 2048, 1536 ], if: :image?

  # Create different versions of your uploaded files:
  version :thumb, if: :image? do
    process resize_to_fit: [ 200, "" ]
  end

  version :large, if: :image? do
    process resize_to_fit: [ 520, "" ]
  end

  # Only MP3 contributions are accepted.
  def extension_allowlist
    %w[mp3]
  end

  # Override the filename of the uploaded files:
  # Avoid using model.id or version_name here, see uploader/store.rb for details.
  # def filename
  #   "something.jpg" if original_filename
  # end

  protected

  def image?(new_file)
    new_file.content_type.try(:include?, "image")
  end
end
