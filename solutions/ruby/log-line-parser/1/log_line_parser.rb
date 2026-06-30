class LogLineParser
  def initialize(line)
    @line = line
  end
    

  def message
    msg = @line.split(":");
    return msg[1].strip;
  end

  def log_level
    msg =@line.split(":");
    msg1 = msg[0].gsub(/[\[\]]/,'')
    return msg1.downcase     
  end

  def reformat
    msg = @line.split(":");
    return "#{msg[1].strip} (#{log_level})" 
  end
end
